/* Key-chain board support (CH32V203C8T6): implements kc_hal.h and runs firmware/app.
 * Pins, register values and sequences follow the original firmware, see ANALYSIS.md 2, 5, 11, 12.
 *
 * Differences from the original: time comes from the free-running SysTick counter, so no interrupt
 * is used while awake; the debug pins stay enabled during sleep, so the board is easier to reflash. */
#include "ch32v20x.h"
#include "kc_app.h"
#include "kc_hal.h"

#include "../../port/keychain_data.h"

/* ---- time: SysTick counts HCLK / 8 = 9 MHz --------------------------------------------- */
#define TICKS_PER_US 9u
#define WATER_FRAME_MS 14u      /* frame time of the original, whose speed the water follows */

static uint32_t ticks(void) { return *(volatile uint32_t *)&SysTick->CNT; }

uint32_t hal_millis(void)       /* must be called at least every 477 s (counter wrap) */
{
    static uint32_t last, rest, ms;
    uint32_t now = ticks();
    rest += now - last;
    last = now;
    ms += rest / (TICKS_PER_US * 1000u);
    rest %= TICKS_PER_US * 1000u;
    return ms;
}

__attribute__((noinline)) static void delay_us(uint32_t us)
{
    uint32_t start = ticks();
    while (ticks() - start < us * TICKS_PER_US) { }
}

static void delay_ms(uint32_t ms) { while (ms--) delay_us(1000); }

/* ---- accelerometer: LIS3DH-compatible, software I2C on PA3 (SDA) and PA4 (SCL) ---------- */
#define SDA GPIO_Pin_3
#define SCL GPIO_Pin_4

static uint8_t accel_addr = 0x32;

static void line(uint16_t pin, int high)
{
    if (high) GPIOA->BSHR = pin; else GPIOA->BCR = pin;
    delay_us(2);
}

static void i2c_start(void) { line(SDA, 1); line(SCL, 1); line(SDA, 0); line(SCL, 0); }
static void i2c_stop(void)  { line(SCL, 0); line(SDA, 0); line(SCL, 1); line(SDA, 1); }

static void i2c_write(uint8_t v)
{
    for (int i = 7; i >= 0; i--) { line(SDA, v >> i & 1); line(SCL, 1); line(SCL, 0); }
    line(SDA, 1);                                       /* ACK clock, ignored like the original */
    line(SCL, 1);
    line(SCL, 0);
}

static uint8_t i2c_read(int more)
{
    uint8_t v = 0;
    line(SDA, 1);
    for (int i = 0; i < 8; i++) {
        line(SCL, 1);
        v = (uint8_t)(v << 1 | ((GPIOA->INDR & SDA) != 0));
        line(SCL, 0);
    }
    line(SDA, !more);                                   /* ACK if more bytes follow */
    line(SCL, 1);
    line(SCL, 0);
    return v;
}

static void accel_read(uint8_t reg, uint8_t *buf, int n)
{
    i2c_start();
    i2c_write(accel_addr);
    i2c_write(reg | 0x80);
    i2c_start();
    i2c_write(accel_addr | 1);
    for (int i = 0; i < n; i++) buf[i] = i2c_read(i < n - 1);
    i2c_stop();
}

static uint8_t accel_reg(uint8_t reg)
{
    uint8_t v;
    accel_read(reg, &v, 1);
    return v;
}

static void accel_write(uint8_t reg, uint8_t v)
{
    i2c_start();
    i2c_write(accel_addr);
    i2c_write(reg);
    i2c_write(v);
    i2c_stop();
}

bool hal_accel_init(void)
{
    static const uint8_t setup[][2] = {                 /* ANALYSIS.md 5.2 */
        { 0x21, 0x00 }, { 0x22, 0x00 }, { 0x23, 0x30 }, { 0x20, 0x67 }, { 0x22, 0x40 },
        { 0x30, 0x0A }, { 0x21, 0x31 }, { 0x24, 0x08 }, { 0x32, 0x02 }, { 0x33, 0x00 },
    };
    bool found = false;
    for (int attempt = 0; attempt < 6 && !found; attempt++) {
        delay_ms(5);                                    /* sensor start-up time */
        for (int i = 0; i < 9; i++) { line(SCL, 0); line(SCL, 1); }   /* free a stuck bus */
        i2c_stop();
        accel_addr = attempt & 1 ? 0x30 : 0x32;
        found = accel_reg(0x0F) == 0x33;
    }
    if (!found) return false;
    for (unsigned i = 0; i < sizeof setup / sizeof setup[0]; i++) accel_write(setup[i][0], setup[i][1]);
    accel_reg(0x31);                                    /* clear the latched interrupt */
    delay_ms(20);                                       /* first samples at 200 Hz */
    return true;
}

void hal_accel_read(int16_t *x, int16_t *y)
{
    uint8_t b[6];
    accel_read(0x28, b, 6);
    *x = (int16_t)((int16_t)(b[0] | b[1] << 8) >> 6);
    *y = (int16_t)((int16_t)(b[2] | b[3] << 8) >> 6);
}

/* ---- LED matrix: 240 charlieplexed LEDs on PB0-PB15, refreshed by TIM1 + DMA --------------
 * Phase k drives pin k high and the cathodes of its lit LEDs low; other pins are Hi-Z.
 * Per 600-tick phase: UP = all outputs high (dark), CC1/CC2 = pin directions, CC4 = light-on time,
 * CC3 = levels (light on until the next UP). */
static uint32_t led_cfg_lo[16], led_cfg_hi[16], led_out[16];
static uint16_t led_on_time[16];
static uint32_t led_all_high = 0xFFFFFFFFu;      /* in RAM: read by DMA */

#define DMA_CFG32 0x2A30u       /* 32-bit, circular, memory -> peripheral, high priority */
#define DMA_CFG16 0x2530u
#define DMA_MINC  0x0080u

static void dma_channel(DMA_Channel_TypeDef *ch, volatile void *periph, const void *mem, uint32_t cfg)
{
    ch->CFGR = 0;
    ch->PADDR = (uint32_t)periph;
    ch->MADDR = (uint32_t)mem;
    ch->CNTR = 16;
    ch->CFGR = cfg;
    ch->CFGR = cfg | 1u;
}

void hal_display(const uint8_t fb[KC_PIXELS])
{
    uint16_t low[16] = { 0 };
    for (int i = 0; i < KC_PIXELS; i++)
        if (fb[i]) {
            unsigned high = LED_MAP[i] / 15u, slot = LED_MAP[i] % 15u;
            low[high] |= (uint16_t)(1u << (slot + (slot >= high)));
        }
    for (unsigned k = 0; k < 16; k++) {
        uint32_t pins = low[k] | 1u << k, lo = 0, hi = 0;
        unsigned n = 0;
        for (unsigned p = 0; p < 8; p++) {
            if (pins >> p & 1) lo |= 3u << (4 * p);     /* push-pull output, 50 MHz */
            if (pins >> (p + 8) & 1) hi |= 3u << (4 * p);
        }
        for (uint32_t b = low[k]; b; b &= b - 1) n++;
        led_cfg_lo[k] = lo;
        led_cfg_hi[k] = hi;
        led_on_time[k] = (uint16_t)(598u - n);          /* more LEDs share pin k: longer on */
    }
}

static void matrix_off(void)
{
    TIM1->DMAINTENR = 0;
    TIM1->CTLR1 = 0;
    DMA1_Channel2->CFGR = DMA1_Channel3->CFGR = DMA1_Channel4->CFGR = 0;
    DMA1_Channel5->CFGR = DMA1_Channel6->CFGR = 0;
    GPIOB->BCR = 0xFFFF;
    GPIOB->CFGLR = 0;
    GPIOB->CFGHR = 0;
}

static void matrix_start(void)
{
    static const uint8_t blank[KC_PIXELS];
    for (int k = 0; k < 16; k++) led_out[k] = 1u << k;
    hal_display(blank);

    matrix_off();
    TIM1->PSC = 20;
    TIM1->ATRLR = 599;                                  /* 5714 phases/s, 357 full frames/s */
    TIM1->CH1CVR = TIM1->CH2CVR = TIM1->CH4CVR = 1;
    TIM1->CH3CVR = 600;
    TIM1->SWEVGR = 1;                                   /* load the prescaler, counter = 0 */
    TIM1->INTFR = 0;
    dma_channel(DMA1_Channel5, &GPIOB->BSHR, &led_all_high, DMA_CFG32);
    dma_channel(DMA1_Channel2, &GPIOB->CFGLR, led_cfg_lo, DMA_CFG32 | DMA_MINC);
    dma_channel(DMA1_Channel3, &GPIOB->CFGHR, led_cfg_hi, DMA_CFG32 | DMA_MINC);
    dma_channel(DMA1_Channel4, &TIM1->CH3CVR, led_on_time, DMA_CFG16 | DMA_MINC);
    dma_channel(DMA1_Channel6, &GPIOB->OUTDR, led_out, DMA_CFG32 | DMA_MINC);
    TIM1->DMAINTENR = TIM_DMA_Update | TIM_DMA_CC1 | TIM_DMA_CC2 | TIM_DMA_CC3 | TIM_DMA_CC4;
    TIM1->CTLR1 = 1;
}

/* ---- settings: same address and format as the original ----------------------------------- */
#define SETTINGS_ADDR 0x0800FC00u

bool hal_nvm_read(uint32_t words[3])
{
    for (int i = 0; i < 3; i++) words[i] = ((const volatile uint32_t *)SETTINGS_ADDR)[i];
    return true;
}

void hal_nvm_write(const uint32_t words[3])
{
    FLASH_Unlock();
    FLASH_ClearFlag(FLASH_FLAG_BSY | FLASH_FLAG_EOP | FLASH_FLAG_WRPRTERR);
    if (FLASH_ErasePage(SETTINGS_ADDR) == FLASH_COMPLETE)
        for (uint32_t i = 0; i < 3; i++) FLASH_ProgramWord(SETTINGS_ADDR + 4 * i, words[i]);
    FLASH_Lock();
}

/* ---- sleep: STOP mode until the accelerometer reports motion on PA7, then reset ----------- */
__attribute__((interrupt)) void EXTI9_5_IRQHandler(void)
{
    EXTI->INTFR = EXTI_Line7;
    NVIC_SystemReset();
}

void hal_enter_sleep(void)
{
    delay_ms(5);                                        /* show the blank frame */
    matrix_off();

    accel_write(0x20, 0x27);                            /* 10 Hz, ANALYSIS.md 5.3 */
    accel_write(0x24, 0x00);
    accel_write(0x32, 0x05);
    accel_write(0x33, 0x00);
    accel_reg(0x31);
    GPIOA->CFGLR = 0x48888888;                          /* I2C pins: pull-up inputs */

    AFIO->EXTICR[1] &= ~0xF000u;                        /* EXTI7 = PA7 */
    EXTI->FTENR &= ~EXTI_Line7;
    EXTI->RTENR |= EXTI_Line7;
    EXTI->INTFR = EXTI_Line7;
    EXTI->INTENR |= EXTI_Line7;
    NVIC_EnableIRQ(EXTI9_5_IRQn);

    for (;;) PWR_EnterSTOPMode(PWR_Regulator_LowPower, PWR_STOPEntry_WFI);
}

/* ---- start-up ---------------------------------------------------------------------------- */
static void board_init(void)
{
    SysTick->CTLR = 0;
    SysTick->CNT = 0;
    SysTick->CTLR = 1;                                  /* free running, HCLK / 8 */

    RCC_AHBPeriphClockCmd(RCC_AHBPeriph_DMA1, ENABLE);
    RCC_APB1PeriphClockCmd(RCC_APB1Periph_PWR, ENABLE);
    RCC_APB2PeriphClockCmd(RCC_APB2Periph_AFIO | RCC_APB2Periph_GPIOA | RCC_APB2Periph_GPIOB |
                           RCC_APB2Periph_GPIOC | RCC_APB2Periph_GPIOD | RCC_APB2Periph_TIM1, ENABLE);

    /* unused pins: pull-up inputs. PA3/PA4 open-drain, PA7 floating, PA13/PA14 stay SWD */
    GPIOA->OUTDR = GPIOC->OUTDR = GPIOD->OUTDR = 0xFFFF;
    GPIOA->CFGLR = 0x48877888;
    GPIOA->CFGHR = (GPIOA->CFGHR & 0xFFF00000u) | 0x00088888u;
    GPIOC->CFGLR = GPIOC->CFGHR = 0x88888888;
    GPIOD->CFGLR = GPIOD->CFGHR = 0x88888888;
}

volatile uint32_t kc_frames, kc_busy_us;       /* read with the debug probe to measure speed */

int main(void)
{
    board_init();
    matrix_start();

    if (!kc_init()) {                                   /* "ERR": no accelerometer */
        delay_ms(1000);
        NVIC_SystemReset();
    }
    for (;;) {
        uint32_t start = ticks();
        uint32_t wait = kc_step();
        uint32_t busy = (ticks() - start) / TICKS_PER_US;
        kc_frames++;
        kc_busy_us = busy;
        if (wait) delay_ms(wait);
        else if (busy < WATER_FRAME_MS * 1000u) delay_us(WATER_FRAME_MS * 1000u - busy);
    }
}
