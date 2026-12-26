; original_firmware_CH32V203C8T6.bin: base 0x00000000, analysed range 0x0000-0x40B0
; recursive descent from reset + vector table; '.word' = not reached as code

_vector_table:
  00004:  .word 0x00000000      ;
  00008:  .word 0x00000000      ;
  0000c:  .word 0x0000178c      ; NMI_Handler                  -> NMI_Handler
  00010:  .word 0x0000178e      ; HardFault_Handler            -> HardFault_Handler
  00014:  .word 0x00000000      ;
  00018:  .word 0x00002b02      ; Ecall_M_Handler              -> Default_Handler
  0001c:  .word 0x00000000      ;
  00020:  .word 0x00000000      ;
  00024:  .word 0x00002b02      ; Ecall_U_Handler              -> Default_Handler
  00028:  .word 0x00002b02      ; Break_Point_Handler          -> Default_Handler
  0002c:  .word 0x00000000      ;
  00030:  .word 0x00000000      ;
  00034:  .word 0x00002b02      ; SysTick_Handler              -> Default_Handler
  00038:  .word 0x00000000      ;
  0003c:  .word 0x00002b02      ; SW_Handler                   -> Default_Handler
  00040:  .word 0x00000000      ;
  00044:  .word 0x00002b02      ; WWDG_IRQHandler              -> Default_Handler
  00048:  .word 0x00002b02      ; PVD_IRQHandler               -> Default_Handler
  0004c:  .word 0x00002b02      ; TAMPER_IRQHandler            -> Default_Handler
  00050:  .word 0x00002b02      ; RTC_IRQHandler               -> Default_Handler
  00054:  .word 0x00002b02      ; FLASH_IRQHandler             -> Default_Handler
  00058:  .word 0x00002b02      ; RCC_IRQHandler               -> Default_Handler
  0005c:  .word 0x00002b02      ; EXTI0_IRQHandler             -> Default_Handler
  00060:  .word 0x00002b02      ; EXTI1_IRQHandler             -> Default_Handler
  00064:  .word 0x00002b02      ; EXTI2_IRQHandler             -> Default_Handler
  00068:  .word 0x00002b02      ; EXTI3_IRQHandler             -> Default_Handler
  0006c:  .word 0x00002b02      ; EXTI4_IRQHandler             -> Default_Handler
  00070:  .word 0x00002b02      ; DMA1_Ch1_IRQHandler          -> Default_Handler
  00074:  .word 0x00002b02      ; DMA1_Ch2_IRQHandler          -> Default_Handler
  00078:  .word 0x00002b02      ; DMA1_Ch3_IRQHandler          -> Default_Handler
  0007c:  .word 0x00002b02      ; DMA1_Ch4_IRQHandler          -> Default_Handler
  00080:  .word 0x00002b02      ; DMA1_Ch5_IRQHandler          -> Default_Handler
  00084:  .word 0x00002b02      ; DMA1_Ch6_IRQHandler          -> Default_Handler
  00088:  .word 0x00002b02      ; DMA1_Ch7_IRQHandler          -> Default_Handler
  0008c:  .word 0x00002b02      ; ADC1_2_IRQHandler            -> Default_Handler
  00090:  .word 0x00002b02      ; USB_HP_CAN1_TX_IRQHandler    -> Default_Handler
  00094:  .word 0x00002b02      ; USB_LP_CAN1_RX0_IRQHandler   -> Default_Handler
  00098:  .word 0x00002b02      ; CAN1_RX1_IRQHandler          -> Default_Handler
  0009c:  .word 0x00002b02      ; CAN1_SCE_IRQHandler          -> Default_Handler
  000a0:  .word 0x000029a2      ; EXTI9_5_IRQHandler           -> EXTI9_5_IRQHandler
  000a4:  .word 0x00002b02      ; TIM1_BRK_IRQHandler          -> Default_Handler
  000a8:  .word 0x00001c70      ; TIM1_UP_IRQHandler           -> TIM1_UP_IRQHandler
  000ac:  .word 0x00002b02      ; TIM1_TRG_COM_IRQHandler      -> Default_Handler
  000b0:  .word 0x00001c82      ; TIM1_CC_IRQHandler           -> TIM1_CC_IRQHandler
  000b4:  .word 0x000029ba      ; TIM2_IRQHandler              -> TIM2_IRQHandler
  000b8:  .word 0x00002b02      ; TIM3_IRQHandler              -> Default_Handler
  000bc:  .word 0x00002b02      ; TIM4_IRQHandler              -> Default_Handler
  000c0:  .word 0x00002b02      ; I2C1_EV_IRQHandler           -> Default_Handler
  000c4:  .word 0x00002b02      ; I2C1_ER_IRQHandler           -> Default_Handler
  000c8:  .word 0x00002b02      ; I2C2_EV_IRQHandler           -> Default_Handler
  000cc:  .word 0x00002b02      ; I2C2_ER_IRQHandler           -> Default_Handler
  000d0:  .word 0x00002b02      ; SPI1_IRQHandler              -> Default_Handler
  000d4:  .word 0x00002b02      ; SPI2_IRQHandler              -> Default_Handler
  000d8:  .word 0x00002b02      ; USART1_IRQHandler            -> Default_Handler
  000dc:  .word 0x00002b02      ; USART2_IRQHandler            -> Default_Handler
  000e0:  .word 0x00002b02      ; USART3_IRQHandler            -> Default_Handler
  000e4:  .word 0x00002b02      ; EXTI15_10_IRQHandler         -> Default_Handler
  000e8:  .word 0x00002b02      ; RTCAlarm_IRQHandler          -> Default_Handler
  000ec:  .word 0x00002b02      ; USBWakeUp_IRQHandler         -> Default_Handler
  000f0:  .word 0x00002b02      ; USBFS_IRQHandler             -> Default_Handler
  000f4:  .word 0x00002b02      ; USBFSWakeUp_IRQHandler       -> Default_Handler
  000f8:  .word 0x00002b02      ;                              -> Default_Handler
  000fc:  .word 0x00002b02      ;                              -> Default_Handler


_start:
  00000:  6f205030   j         0x2b04                          ; -> handle_reset

__riscv_save_12:
  00100:  3971       c.addi16sp sp, -0x40
  00102:  0143       c.li      t1, 0
  00104:  6ec6       c.swsp    s11, 0xc(sp)
  00106:  19a0       c.j       0x10c                           ; -> 0x10c

__riscv_save_10:
  00108:  3971       c.addi16sp sp, -0x40
  0010a:  4153       c.li      t1, -0x10
  0010c:  6ac8       c.swsp    s10, 0x10(sp)
  0010e:  66ca       c.swsp    s9, 0x14(sp)
  00110:  62cc       c.swsp    s8, 0x18(sp)
  00112:  5ece       c.swsp    s7, 0x1c(sp)
  00114:  21a0       c.j       0x11c                           ; -> 0x11c
  00116:  .byte 01 00                                           ; ..

__riscv_save_4:
  00118:  3971       c.addi16sp sp, -0x40
  0011a:  0153       c.li      t1, -0x20
  0011c:  5ad0       c.swsp    s6, 0x20(sp)
  0011e:  56d2       c.swsp    s5, 0x24(sp)
  00120:  52d4       c.swsp    s4, 0x28(sp)
  00122:  4ed6       c.swsp    s3, 0x2c(sp)
  00124:  4ad8       c.swsp    s2, 0x30(sp)
  00126:  26da       c.swsp    s1, 0x34(sp)
  00128:  22dc       c.swsp    s0, 0x38(sp)
  0012a:  06de       c.swsp    ra, 0x3c(sp)
  0012c:  33016140   sub       sp, sp, t1
  00130:  8282       c.jr      t0
  00132:  .byte 01 00                                           ; ..

__riscv_save_2:
  00134:  4111       c.addi    sp, -0x10
  00136:  4ac0       c.swsp    s2, 0(sp)
  00138:  26c2       c.swsp    s1, 4(sp)
  0013a:  22c4       c.swsp    s0, 8(sp)
  0013c:  06c6       c.swsp    ra, 0xc(sp)
  0013e:  8282       c.jr      t0
  00140:  b24d       c.lwsp    s11, 0xc(sp)
  00142:  4101       c.addi    sp, 0x10
  00144:  024d       c.lwsp    s10, 0(sp)
  00146:  924c       c.lwsp    s9, 4(sp)
  00148:  224c       c.lwsp    s8, 8(sp)
  0014a:  b24b       c.lwsp    s7, 0xc(sp)
  0014c:  4101       c.addi    sp, 0x10
  0014e:  0100       c.nop     
  00150:  024b       c.lwsp    s6, 0(sp)
  00152:  924a       c.lwsp    s5, 4(sp)
  00154:  224a       c.lwsp    s4, 8(sp)
  00156:  b249       c.lwsp    s3, 0xc(sp)
  00158:  4101       c.addi    sp, 0x10
  0015a:  0100       c.nop     
  0015c:  0249       c.lwsp    s2, 0(sp)
  0015e:  9244       c.lwsp    s1, 4(sp)
  00160:  2244       c.lwsp    s0, 8(sp)
  00162:  b240       c.lwsp    ra, 0xc(sp)
  00164:  4101       c.addi    sp, 0x10
  00166:  8280       c.jr      ra

memset:
  00168:  2a83       c.mv      t1, a0
  0016a:  11c6       c.beqz    a2, 0x176                       ; -> 0x176
  0016c:  2300b300   sb        a1, 0(t1)
  00170:  7d16       c.addi    a2, -1
  00172:  0503       c.addi    t1, 1
  00174:  65fe       c.bnez    a2, 0x16c                       ; -> 0x16c
  00176:  8280       c.jr      ra

memcpy:
  00178:  2a83       c.mv      t1, a0
  0017a:  09ca       c.beqz    a2, 0x18c                       ; -> 0x18c
  0017c:  83830500   lb        t2, 0(a1)
  00180:  23007300   sb        t2, 0(t1)
  00184:  7d16       c.addi    a2, -1
  00186:  0503       c.addi    t1, 1
  00188:  8505       c.addi    a1, 1
  0018a:  6dfa       c.bnez    a2, 0x17c                       ; -> 0x17c
  0018c:  8280       c.jr      ra

i2c_start:
  0018e:  eff27ffa   jal       t0, 0x134                       ; -> __riscv_save_2
  00192:  0945       c.li      a0, 2
  00194:  37140140   lui       s0, 0x40011                     ; 0x40011000 GPIOC
  00198:  13040480   addi      s0, s0, -0x800                  ; = 0x40010800 GPIOA+0x0
  0019c:  ef30c00e   jal       0x3288                          ; -> Delay_Us
  001a0:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  001a2:  0945       c.li      a0, 2
  001a4:  93e70701   ori       a5, a5, 0x10
  001a8:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  001aa:  ef30e00d   jal       0x3288                          ; -> Delay_Us
  001ae:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  001b0:  0945       c.li      a0, 2
  001b2:  93e78700   ori       a5, a5, 8
  001b6:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  001b8:  ef30000d   jal       0x3288                          ; -> Delay_Us
  001bc:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  001be:  0945       c.li      a0, 2
  001c0:  93e78700   ori       a5, a5, 8
  001c4:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  001c6:  ef30200c   jal       0x3288                          ; -> Delay_Us
  001ca:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  001cc:  0945       c.li      a0, 2
  001ce:  93e70701   ori       a5, a5, 0x10
  001d2:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  001d4:  ef30400b   jal       0x3288                          ; -> Delay_Us
  001d8:  51b7       c.j       0x15c                           ; -> 0x15c

i2c_stop:
  001da:  eff2bff5   jal       t0, 0x134                       ; -> __riscv_save_2
  001de:  0945       c.li      a0, 2
  001e0:  37140140   lui       s0, 0x40011                     ; 0x40011000 GPIOC
  001e4:  13040480   addi      s0, s0, -0x800                  ; = 0x40010800 GPIOA+0x0
  001e8:  ef30000a   jal       0x3288                          ; -> Delay_Us
  001ec:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  001ee:  0945       c.li      a0, 2
  001f0:  93e70701   ori       a5, a5, 0x10
  001f4:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  001f6:  ef302009   jal       0x3288                          ; -> Delay_Us
  001fa:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  001fc:  0945       c.li      a0, 2
  001fe:  93e78700   ori       a5, a5, 8
  00202:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  00204:  ef304008   jal       0x3288                          ; -> Delay_Us
  00208:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  0020a:  0945       c.li      a0, 2
  0020c:  93e70701   ori       a5, a5, 0x10
  00210:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  00212:  ef306007   jal       0x3288                          ; -> Delay_Us
  00216:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  00218:  0945       c.li      a0, 2
  0021a:  93e78700   ori       a5, a5, 8
  0021e:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  00220:  ef308006   jal       0x3288                          ; -> Delay_Us
  00224:  25bf       c.j       0x15c                           ; -> 0x15c

i2c_read_byte:
  00226:  eff23fef   jal       t0, 0x118                       ; -> __riscv_save_4
  0022a:  37140140   lui       s0, 0x40011                     ; 0x40011000 GPIOC
  0022e:  13040480   addi      s0, s0, -0x800                  ; = 0x40010800 GPIOA+0x0
  00232:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  00234:  aa89       c.mv      s3, a0
  00236:  2149       c.li      s2, 8
  00238:  93e78700   ori       a5, a5, 8
  0023c:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  0023e:  8144       c.li      s1, 0
  00240:  0945       c.li      a0, 2
  00242:  ef306004   jal       0x3288                          ; -> Delay_Us
  00246:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  00248:  0945       c.li      a0, 2
  0024a:  8604       c.slli    s1, 1
  0024c:  93e70701   ori       a5, a5, 0x10
  00250:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  00252:  ef306003   jal       0x3288                          ; -> Delay_Us
  00256:  1c44       c.lw      a5, 8(s0)                       ; GPIOA+0x8
  00258:  93f4f40f   andi      s1, s1, 0xff
  0025c:  a18b       c.andi    a5, 8
  0025e:  99c3       c.beqz    a5, 0x264                       ; -> 0x264
  00260:  93e41400   ori       s1, s1, 1
  00264:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  00266:  7d19       c.addi    s2, -1
  00268:  0945       c.li      a0, 2
  0026a:  93e70701   ori       a5, a5, 0x10
  0026e:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  00270:  1379f90f   andi      s2, s2, 0xff
  00274:  ef304001   jal       0x3288                          ; -> Delay_Us
  00278:  e31409fc   bnez      s2, 0x240                       ; -> 0x240
  0027c:  8547       c.li      a5, 1
  0027e:  6391f904   bne       s3,a5, 0x2c0                    ; -> 0x2c0
  00282:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  00284:  93e78700   ori       a5, a5, 8
  00288:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  0028a:  0945       c.li      a0, 2
  0028c:  37140140   lui       s0, 0x40011                     ; 0x40011000 GPIOC
  00290:  13040480   addi      s0, s0, -0x800                  ; = 0x40010800 GPIOA+0x0
  00294:  ef20507f   jal       0x3288                          ; -> Delay_Us
  00298:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  0029a:  0945       c.li      a0, 2
  0029c:  93e70701   ori       a5, a5, 0x10
  002a0:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  002a2:  ef20707e   jal       0x3288                          ; -> Delay_Us
  002a6:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  002a8:  0945       c.li      a0, 2
  002aa:  93e70701   ori       a5, a5, 0x10
  002ae:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  002b0:  ef20907d   jal       0x3288                          ; -> Delay_Us
  002b4:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  002b6:  2685       c.mv      a0, s1
  002b8:  93e78700   ori       a5, a5, 8
  002bc:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  002be:  49bd       c.j       0x150                           ; -> 0x150
  002c0:  1c48       c.lw      a5, 0x10(s0)
  002c2:  93e78700   ori       a5, a5, 8
  002c6:  1cc8       c.sw      a5, 0x10(s0)
  002c8:  c9b7       c.j       0x28a                           ; -> 0x28a

i2c_write_byte:
  002ca:  eff2bfe6   jal       t0, 0x134                       ; -> __riscv_save_2
  002ce:  37140140   lui       s0, 0x40011                     ; 0x40011000 GPIOC
  002d2:  2a89       c.mv      s2, a0
  002d4:  a144       c.li      s1, 8
  002d6:  13040480   addi      s0, s0, -0x800                  ; = 0x40010800 GPIOA+0x0
  002da:  93178901   slli      a5, s2, 0x18
  002de:  e187       c.srai    a5, 0x18
  002e0:  63dd0704   bgez      a5, 0x33a                       ; -> 0x33a
  002e4:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  002e6:  93e78700   ori       a5, a5, 8
  002ea:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  002ec:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  002ee:  0945       c.li      a0, 2
  002f0:  fd14       c.addi    s1, -1
  002f2:  93e70701   ori       a5, a5, 0x10
  002f6:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  002f8:  ef201079   jal       0x3288                          ; -> Delay_Us
  002fc:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  002fe:  0945       c.li      a0, 2
  00300:  93f4f40f   andi      s1, s1, 0xff
  00304:  93e70701   ori       a5, a5, 0x10
  00308:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  0030a:  ef20f077   jal       0x3288                          ; -> Delay_Us
  0030e:  0609       c.slli    s2, 1
  00310:  e9f4       c.bnez    s1, 0x2da                       ; -> 0x2da
  00312:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  00314:  0945       c.li      a0, 2
  00316:  93e78700   ori       a5, a5, 8
  0031a:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  0031c:  ef20d076   jal       0x3288                          ; -> Delay_Us
  00320:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  00322:  0945       c.li      a0, 2
  00324:  93e70701   ori       a5, a5, 0x10
  00328:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  0032a:  ef20f075   jal       0x3288                          ; -> Delay_Us
  0032e:  1c44       c.lw      a5, 8(s0)                       ; GPIOA+0x8
  00330:  5c48       c.lw      a5, 0x14(s0)                    ; GPIOA+0x14
  00332:  93e70701   ori       a5, a5, 0x10
  00336:  5cc8       c.sw      a5, 0x14(s0)                    ; GPIOA+0x14
  00338:  15b5       c.j       0x15c                           ; -> 0x15c
  0033a:  5c48       c.lw      a5, 0x14(s0)
  0033c:  93e78700   ori       a5, a5, 8
  00340:  5cc8       c.sw      a5, 0x14(s0)
  00342:  6db7       c.j       0x2ec                           ; -> 0x2ec

accel_read_reg:
  00344:  eff25fdd   jal       t0, 0x118                       ; -> __riscv_save_4
  00348:  9309f6ff   addi      s3, a2, -1
  0034c:  2e89       c.mv      s2, a1
  0034e:  aa84       c.mv      s1, a0
  00350:  37040020   lui       s0, 0x20000                     ; 0x20000000 g_cfg_hi
  00354:  2d3d       c.jal     0x18e                           ; -> i2c_start
  00356:  03450408   lbu       a0, 0x80(s0)                    ; g_i2c_addr
  0035a:  853f       c.jal     0x2ca                           ; -> i2c_write_byte
  0035c:  13e50408   ori       a0, s1, 0x80
  00360:  ad37       c.jal     0x2ca                           ; -> i2c_write_byte
  00362:  3535       c.jal     0x18e                           ; -> i2c_start
  00364:  03450408   lbu       a0, 0x80(s0)                    ; g_i2c_addr
  00368:  b3343001   snez      s1, s3
  0036c:  b3049040   neg       s1, s1
  00370:  13651500   ori       a0, a0, 1
  00374:  993f       c.jal     0x2ca                           ; -> i2c_write_byte
  00376:  9588       c.andi    s1, 5
  00378:  0144       c.li      s0, 0
  0037a:  63499400   blt       s0,s1, 0x38c                    ; -> 0x38c
  0037e:  0145       c.li      a0, 0
  00380:  5d35       c.jal     0x226                           ; -> i2c_read_byte
  00382:  4e99       c.add     s2, s3
  00384:  2300a900   sb        a0, 0(s2)
  00388:  893d       c.jal     0x1da                           ; -> i2c_stop
  0038a:  d9b3       c.j       0x150                           ; -> 0x150
  0038c:  330a8900   add       s4, s2, s0
  00390:  0545       c.li      a0, 1
  00392:  0504       c.addi    s0, 1
  00394:  493d       c.jal     0x226                           ; -> i2c_read_byte
  00396:  6204       c.slli    s0, 0x18
  00398:  2300aa00   sb        a0, 0(s4)
  0039c:  6184       c.srai    s0, 0x18
  0039e:  f1bf       c.j       0x37a                           ; -> 0x37a

accel_write_reg:
  003a0:  eff25fd9   jal       t0, 0x134                       ; -> __riscv_save_2
  003a4:  4111       c.addi    sp, -0x10
  003a6:  2ec6       c.swsp    a1, 0xc(sp)
  003a8:  2a84       c.mv      s0, a0
  003aa:  d533       c.jal     0x18e                           ; -> i2c_start
  003ac:  b7070020   lui       a5, 0x20000                     ; 0x20000000 g_cfg_hi
  003b0:  03c50708   lbu       a0, 0x80(a5)                    ; g_i2c_addr
  003b4:  193f       c.jal     0x2ca                           ; -> i2c_write_byte
  003b6:  2285       c.mv      a0, s0
  003b8:  093f       c.jal     0x2ca                           ; -> i2c_write_byte
  003ba:  0886       xw.c.lbusp a0, 0xc(sp)
  003bc:  3937       c.jal     0x2ca                           ; -> i2c_write_byte
  003be:  313d       c.jal     0x1da                           ; -> i2c_stop
  003c0:  4101       c.addi    sp, 0x10
  003c2:  69bb       c.j       0x15c                           ; -> 0x15c

accel_clear_int:
  003c4:  eff21fd7   jal       t0, 0x134                       ; -> __riscv_save_2
  003c8:  4111       c.addi    sp, -0x10
  003ca:  9305f100   addi      a1, sp, 0xf
  003ce:  0546       c.li      a2, 1
  003d0:  13051003   addi      a0, zero, 0x31
  003d4:  a3070100   sb        zero, 0xf(sp)
  003d8:  b537       c.jal     0x344                           ; -> accel_read_reg
  003da:  8887       xw.c.lbusp a0, 0xf(sp)
  003dc:  4101       c.addi    sp, 0x10
  003de:  bdbb       c.j       0x15c                           ; -> 0x15c

accel_int_ths_run:
  003e0:  eff25fd5   jal       t0, 0x134                       ; -> __riscv_save_2
  003e4:  8945       c.li      a1, 2
  003e6:  13052003   addi      a0, zero, 0x32
  003ea:  5d3f       c.jal     0x3a0                           ; -> accel_write_reg
  003ec:  8145       c.li      a1, 0
  003ee:  13053003   addi      a0, zero, 0x33
  003f2:  7d37       c.jal     0x3a0                           ; -> accel_write_reg
  003f4:  c13f       c.jal     0x3c4                           ; -> accel_clear_int
  003f6:  9db3       c.j       0x15c                           ; -> 0x15c

accel_int_config:
  003f8:  eff2dfd3   jal       t0, 0x134                       ; -> __riscv_save_2
  003fc:  93050004   addi      a1, zero, 0x40
  00400:  13052002   addi      a0, zero, 0x22
  00404:  713f       c.jal     0x3a0                           ; -> accel_write_reg
  00406:  a945       c.li      a1, 0xa
  00408:  13050003   addi      a0, zero, 0x30
  0040c:  513f       c.jal     0x3a0                           ; -> accel_write_reg
  0040e:  93051003   addi      a1, zero, 0x31
  00412:  13051002   addi      a0, zero, 0x21
  00416:  6937       c.jal     0x3a0                           ; -> accel_write_reg
  00418:  a145       c.li      a1, 8
  0041a:  13054002   addi      a0, zero, 0x24
  0041e:  4937       c.jal     0x3a0                           ; -> accel_write_reg
  00420:  c137       c.jal     0x3e0                           ; -> accel_int_ths_run
  00422:  0145       c.li      a0, 0
  00424:  25bb       c.j       0x15c                           ; -> 0x15c

accel_init:
  00426:  eff2ffd0   jal       t0, 0x134                       ; -> __riscv_save_2
  0042a:  0111       c.addi    sp, -0x20
  0042c:  8545       c.li      a1, 1
  0042e:  1145       c.li      a0, 4
  00430:  ef207050   jal       0x3136                          ; -> RCC_APB2PeriphClockCmd
  00434:  37140140   lui       s0, 0x40011                     ; 0x40011000 GPIOC
  00438:  13040480   addi      s0, s0, -0x800                  ; = 0x40010800 GPIOA+0x0
  0043c:  5149       c.li      s2, 0x14
  0043e:  231b0100   sh        zero, 0x16(sp)
  00442:  e147       c.li      a5, 0x18
  00444:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  00446:  8d44       c.li      s1, 3
  00448:  a147       c.li      a5, 8
  0044a:  2285       c.mv      a0, s0
  0044c:  b3052101   add       a1, sp, s2
  00450:  fc82       xw.c.shsp a5, 0x14(sp)
  00452:  26cc       c.swsp    s1, 0x18(sp)
  00454:  4ace       c.swsp    s2, 0x1c(sp)
  00456:  ef20701c   jal       0x2e1c                          ; -> GPIO_Init
  0045a:  c147       c.li      a5, 0x10
  0045c:  2285       c.mv      a0, s0
  0045e:  b3052101   add       a1, sp, s2
  00462:  fc82       xw.c.shsp a5, 0x14(sp)
  00464:  26cc       c.swsp    s1, 0x18(sp)
  00466:  4ace       c.swsp    s2, 0x1c(sp)
  00468:  ef20501b   jal       0x2e1c                          ; -> GPIO_Init
  0046c:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  0046e:  b7040020   lui       s1, 0x20000                     ; 0x20000000 g_cfg_hi
  00472:  0546       c.li      a2, 1
  00474:  93e70701   ori       a5, a5, 0x10
  00478:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  0047a:  1c48       c.lw      a5, 0x10(s0)                    ; GPIOA+0x10
  0047c:  2c00       c.addi4spn a1, sp, 8
  0047e:  3d45       c.li      a0, 0xf
  00480:  93e78700   ori       a5, a5, 8
  00484:  1cc8       c.sw      a5, 0x10(s0)                    ; GPIOA+0x10
  00486:  93072003   addi      a5, zero, 0x32
  0048a:  2380f408   sb        a5, 0x80(s1)                    ; g_i2c_addr
  0048e:  02c4       c.swsp    zero, 8(sp)
  00490:  02c6       c.swsp    zero, 0xc(sp)
  00492:  23180100   sh        zero, 0x10(sp)
  00496:  7d35       c.jal     0x344                           ; -> accel_read_reg
  00498:  1c84       xw.c.lbusp a5, 0x8(sp)
  0049a:  13043003   addi      s0, zero, 0x33
  0049e:  63988702   bne       a5,s0, 0x4ce                    ; -> 0x4ce
  004a2:  8145       c.li      a1, 0
  004a4:  13051002   addi      a0, zero, 0x21
  004a8:  e53d       c.jal     0x3a0                           ; -> accel_write_reg
  004aa:  8145       c.li      a1, 0
  004ac:  13052002   addi      a0, zero, 0x22
  004b0:  c53d       c.jal     0x3a0                           ; -> accel_write_reg
  004b2:  93050003   addi      a1, zero, 0x30
  004b6:  13053002   addi      a0, zero, 0x23
  004ba:  dd35       c.jal     0x3a0                           ; -> accel_write_reg
  004bc:  93057006   addi      a1, zero, 0x67
  004c0:  13050002   addi      a0, zero, 0x20
  004c4:  f13d       c.jal     0x3a0                           ; -> accel_write_reg
  004c6:  0d3f       c.jal     0x3f8                           ; -> accel_int_config
  004c8:  0145       c.li      a0, 0
  004ca:  0561       c.addi16sp sp, 0x20
  004cc:  41b9       c.j       0x15c                           ; -> 0x15c
  004ce:  93070003   addi      a5, zero, 0x30
  004d2:  0546       c.li      a2, 1
  004d4:  2c00       c.addi4spn a1, sp, 8
  004d6:  3d45       c.li      a0, 0xf
  004d8:  2380f408   sb        a5, 0x80(s1)
  004dc:  23040100   sb        zero, 8(sp)
  004e0:  9535       c.jal     0x344                           ; -> accel_read_reg
  004e2:  1c84       xw.c.lbusp a5, 0x8(sp)
  004e4:  e38f87fa   beq       a5,s0, 0x4a2                    ; -> 0x4a2
  004e8:  0545       c.li      a0, 1
  004ea:  c5b7       c.j       0x4ca                           ; -> 0x4ca

accel_sleep_config:
  004ec:  eff29fc4   jal       t0, 0x134                       ; -> __riscv_save_2
  004f0:  93057002   addi      a1, zero, 0x27
  004f4:  13050002   addi      a0, zero, 0x20
  004f8:  6535       c.jal     0x3a0                           ; -> accel_write_reg
  004fa:  8145       c.li      a1, 0
  004fc:  13054002   addi      a0, zero, 0x24
  00500:  4535       c.jal     0x3a0                           ; -> accel_write_reg
  00502:  9545       c.li      a1, 5
  00504:  13052003   addi      a0, zero, 0x32
  00508:  613d       c.jal     0x3a0                           ; -> accel_write_reg
  0050a:  8145       c.li      a1, 0
  0050c:  13053003   addi      a0, zero, 0x33
  00510:  413d       c.jal     0x3a0                           ; -> accel_write_reg
  00512:  4d3d       c.jal     0x3c4                           ; -> accel_clear_int
  00514:  a1b1       c.j       0x15c                           ; -> 0x15c

accel_read_xyz:
  00516:  eff2ffc1   jal       t0, 0x134                       ; -> __riscv_save_2
  0051a:  4111       c.addi    sp, -0x10
  0051c:  2a84       c.mv      s0, a0
  0051e:  ae84       c.mv      s1, a1
  00520:  3289       c.mv      s2, a2
  00522:  4c00       c.addi4spn a1, sp, 4
  00524:  1946       c.li      a2, 6
  00526:  13058002   addi      a0, zero, 0x28
  0052a:  02c2       c.swsp    zero, 4(sp)
  0052c:  02c4       c.swsp    zero, 8(sp)
  0052e:  23160100   sh        zero, 0xc(sp)
  00532:  093d       c.jal     0x344                           ; -> accel_read_reg
  00534:  83164100   lh        a3, 4(sp)
  00538:  03176100   lh        a4, 6(sp)
  0053c:  83178100   lh        a5, 8(sp)
  00540:  9986       c.srai    a3, 6
  00542:  16a0       xw.c.sh   a3, 0x0(s0)
  00544:  1987       c.srai    a4, 6
  00546:  9aa0       xw.c.sh   a4, 0x0(s1)
  00548:  9987       c.srai    a5, 6
  0054a:  2310f900   sh        a5, 0(s2)
  0054e:  4101       c.addi    sp, 0x10
  00550:  31b1       c.j       0x15c                           ; -> 0x15c

led_clear_all:
  00552:  eff23fbe   jal       t0, 0x134                       ; -> __riscv_save_2
  00556:  4111       c.addi    sp, -0x10
  00558:  0145       c.li      a0, 0
  0055a:  1304000f   addi      s0, zero, 0xf0
  0055e:  8145       c.li      a1, 0
  00560:  2ac6       c.swsp    a0, 0xc(sp)
  00562:  ef104032   jal       0x1886                          ; -> led_set_pixel
  00566:  3245       c.lwsp    a0, 0xc(sp)
  00568:  0505       c.addi    a0, 1
  0056a:  4205       c.slli    a0, 0x10
  0056c:  4181       c.srli    a0, 0x10
  0056e:  e31885fe   bne       a0,s0, 0x55e                    ; -> 0x55e
  00572:  4101       c.addi    sp, 0x10
  00574:  e5b6       c.j       0x15c                           ; -> 0x15c

draw_bitmap:
  00576:  eff23fba   jal       t0, 0x118                       ; -> __riscv_save_4
  0057a:  3d44       c.li      s0, 0xf
  0057c:  c169       c.lui     s3, 0x10                        ; 0x00010000
  0057e:  4111       c.addi    sp, -0x10
  00580:  aa84       c.mv      s1, a0
  00582:  228a       c.mv      s4, s0
  00584:  fd19       c.addi    s3, -1                          ; = 0x0000FFFF
  00586:  2285       c.mv      a0, s0
  00588:  0149       c.li      s2, 0
  0058a:  b3872401   add       a5, s1, s2
  0058e:  9c23       xw.c.lbu  a5, 0x0(a5)
  00590:  91c7       c.beqz    a5, 0x59c                       ; -> 0x59c
  00592:  8545       c.li      a1, 1
  00594:  2ac6       c.swsp    a0, 0xc(sp)
  00596:  ef10002f   jal       0x1886                          ; -> led_set_pixel
  0059a:  3245       c.lwsp    a0, 0xc(sp)
  0059c:  4105       c.addi    a0, 0x10
  0059e:  4205       c.slli    a0, 0x10
  005a0:  0509       c.addi    s2, 1
  005a2:  4181       c.srli    a0, 0x10
  005a4:  e31349ff   bne       s2,s4, 0x58a                    ; -> 0x58a
  005a8:  7d14       c.addi    s0, -1
  005aa:  4204       c.slli    s0, 0x10
  005ac:  4180       c.srli    s0, 0x10
  005ae:  bd04       c.addi    s1, 0xf
  005b0:  e31b34fd   bne       s0,s3, 0x586                    ; -> 0x586
  005b4:  4101       c.addi    sp, 0x10
  005b6:  69be       c.j       0x150                           ; -> 0x150

love_draw_letter:
  005b8:  83c70184   lbu       a5, -0x7c0(gp)                  ; g_love_letter
  005bc:  0547       c.li      a4, 1
  005be:  638ae700   beq       a5,a4, 0x5d2                    ; -> 0x5d2
  005c2:  0947       c.li      a4, 2
  005c4:  638be700   beq       a5,a4, 0x5da                    ; -> 0x5da
  005c8:  89ef       c.bnez    a5, 0x5e2                       ; -> 0x5e2
  005ca:  1165       c.lui     a0, 4                           ; 0x00004000
  005cc:  13050538   addi      a0, a0, 0x380                   ; = 0x00004380
  005d0:  5db7       c.j       0x576                           ; -> draw_bitmap
  005d2:  1165       c.lui     a0, 4                           ; 0x00004000
  005d4:  13050529   addi      a0, a0, 0x290                   ; = 0x00004290
  005d8:  e5bf       c.j       0x5d0                           ; -> 0x5d0
  005da:  1165       c.lui     a0, 4                           ; 0x00004000
  005dc:  1305051a   addi      a0, a0, 0x1a0                   ; = 0x000041A0
  005e0:  c5bf       c.j       0x5d0                           ; -> 0x5d0
  005e2:  1165       c.lui     a0, 4                           ; 0x00004000
  005e4:  1305050b   addi      a0, a0, 0xb0                    ; = 0x000040B0
  005e8:  e5b7       c.j       0x5d0                           ; -> 0x5d0

love_start:
  005ea:  eff2bfb4   jal       t0, 0x134                       ; -> __riscv_save_2
  005ee:  23800184   sb        zero, -0x7c0(gp)                ; g_love_letter
  005f2:  23ae0182   sw        zero, -0x7c4(gp)                ; g_love_timer
  005f6:  b13f       c.jal     0x552                           ; -> led_clear_all
  005f8:  c137       c.jal     0x5b8                           ; -> love_draw_letter
  005fa:  ef100056   jal       0x1b5a                          ; -> matrix_start
  005fe:  b9be       c.j       0x15c                           ; -> 0x15c

love_tick:
  00600:  eff25fb3   jal       t0, 0x134                       ; -> __riscv_save_2
  00604:  83a7c183   lw        a5, -0x7c4(gp)                  ; g_love_timer
  00608:  9306b044   addi      a3, zero, 0x44b
  0060c:  93878702   addi      a5, a5, 0x28
  00610:  63edf600   bltu      a3,a5, 0x62a                    ; -> 0x62a
  00614:  23aef182   sw        a5, -0x7c4(gp)                  ; g_love_timer
  00618:  2d3f       c.jal     0x552                           ; -> led_clear_all
  0061a:  793f       c.jal     0x5b8                           ; -> love_draw_letter
  0061c:  ef10e053   jal       0x1b5a                          ; -> matrix_start
  00620:  13058002   addi      a0, zero, 0x28
  00624:  ef20b049   jal       0x32be                          ; -> Delay_Ms
  00628:  15be       c.j       0x15c                           ; -> 0x15c
  0062a:  23ae0182   sw        zero, -0x7c4(gp)                ; g_love_timer
  0062e:  83c70184   lbu       a5, -0x7c0(gp)                  ; g_love_letter
  00632:  8d46       c.li      a3, 3
  00634:  8507       c.addi    a5, 1
  00636:  93f7f70f   andi      a5, a5, 0xff
  0063a:  63e5f600   bltu      a3,a5, 0x644                    ; -> 0x644
  0063e:  2380f184   sb        a5, -0x7c0(gp)                  ; g_love_letter
  00642:  d9bf       c.j       0x618                           ; -> 0x618
  00644:  23800184   sb        zero, -0x7c0(gp)                ; g_love_letter
  00648:  c1bf       c.j       0x618                           ; -> 0x618

flip_init:
  0064a:  eff2ffab   jal       t0, 0x108                       ; -> __riscv_save_10
  0064e:  37350020   lui       a0, 0x20003                     ; 0x20003000 SRAM
  00652:  13060046   addi      a2, zero, 0x460
  00656:  8145       c.li      a1, 0
  00658:  130505a7   addi      a0, a0, -0x590                  ; = 0x20002A70 SRAM+0x2A70
  0065c:  3136       c.jal     0x168                           ; -> memset
  0065e:  37250020   lui       a0, 0x20002                     ; 0x20002000 SRAM
  00662:  1306804c   addi      a2, zero, 0x4c8
  00666:  8145       c.li      a1, 0
  00668:  1305855a   addi      a0, a0, 0x5a8                   ; = 0x200025A8 SRAM+0x25A8
  0066c:  f53c       c.jal     0x168                           ; -> memset
  0066e:  37250020   lui       a0, 0x20002                     ; 0x20002000 SRAM
  00672:  1306804c   addi      a2, zero, 0x4c8
  00676:  8145       c.li      a1, 0
  00678:  1305050e   addi      a0, a0, 0xe0                    ; = 0x200020E0 SRAM+0x20E0
  0067c:  f534       c.jal     0x168                           ; -> memset
  0067e:  37250020   lui       a0, 0x20002                     ; 0x20002000 SRAM
  00682:  1306804c   addi      a2, zero, 0x4c8
  00686:  8145       c.li      a1, 0
  00688:  130585c1   addi      a0, a0, -0x3e8                  ; = 0x20001C18 SRAM+0x1C18
  0068c:  f13c       c.jal     0x168                           ; -> memset
  0068e:  37150020   lui       a0, 0x20001                     ; 0x20001000 SRAM
  00692:  1306804c   addi      a2, zero, 0x4c8
  00696:  8145       c.li      a1, 0
  00698:  13050575   addi      a0, a0, 0x750                   ; = 0x20001750 SRAM+0x1750
  0069c:  f134       c.jal     0x168                           ; -> memset
  0069e:  1306804c   addi      a2, zero, 0x4c8
  006a2:  8145       c.li      a1, 0
  006a4:  13858107   addi      a0, gp, 0x78                    ; = 0x200008F8 SRAM+0x8F8
  006a8:  c134       c.jal     0x168                           ; -> memset
  006aa:  13062013   addi      a2, zero, 0x132
  006ae:  8545       c.li      a1, 1
  006b0:  1385c1a7   addi      a0, gp, -0x584                  ; = 0x200002FC SRAM+0x2FC
  006b4:  553c       c.jal     0x168                           ; -> memset
  006b6:  37070020   lui       a4, 0x20000                     ; 0x20000000 g_cfg_hi
  006ba:  37080200   lui       a6, 0x20                        ; 0x00020000
  006be:  23a60184   sw        zero, -0x7b4(gp)                ; g_flip_restDensity
  006c2:  13070743   addi      a4, a4, 0x430                   ; = 0x20000430 SRAM+0x430
  006c6:  0146       c.li      a2, 0
  006c8:  0508       c.addi    a6, 1                           ; = 0x00020001
  006ca:  c948       c.li      a7, 0x12
  006cc:  4543       c.li      t1, 0x11
  006ce:  1375f6fe   andi      a0, a2, -0x11
  006d2:  13351500   seqz      a0, a0
  006d6:  ba85       c.mv      a1, a4
  006d8:  8146       c.li      a3, 0
  006da:  b357d800   srl       a5, a6, a3
  006de:  858b       c.andi    a5, 1
  006e0:  c98f       c.or      a5, a0
  006e2:  93c71700   xori      a5, a5, 1
  006e6:  e207       c.slli    a5, 0x18
  006e8:  9cc1       c.sw      a5, 0(a1)
  006ea:  8506       c.addi    a3, 1
  006ec:  9105       c.addi    a1, 4
  006ee:  e39616ff   bne       a3,a7, 0x6da                    ; -> 0x6da
  006f2:  0506       c.addi    a2, 1
  006f4:  13078704   addi      a4, a4, 0x48                    ; = 0x20000478 SRAM+0x478
  006f8:  e31b66fc   bne       a2,t1, 0x6ce                    ; -> 0x6ce
  006fc:  b7e50400   lui       a1, 0x4e                        ; 0x0004E000
  00700:  9385f5d2   addi      a1, a1, -0x2d1                  ; = 0x0004DD2F
  00704:  37050002   lui       a0, 0x2000                      ; 0x02000000
  00708:  ef20504f   jal       0x33fc                          ; -> _IQ24mpy
  0070c:  aa85       c.mv      a1, a0
  0070e:  aa8c       c.mv      s9, a0
  00710:  37b5dd00   lui       a0, 0xddb                       ; 0x00DDB000
  00714:  1305753d   addi      a0, a0, 0x3d7                   ; = 0x00DDB3D7
  00718:  ef20504e   jal       0x33fc                          ; -> _IQ24mpy
  0071c:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00720:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00724:  2a8d       c.mv      s10, a0
  00726:  37050001   lui       a0, 0x1000                      ; 0x01000000
  0072a:  ef20d03c   jal       0x32f6                          ; -> _IQ24div
  0072e:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00732:  23a8a184   sw        a0, -0x7b0(gp)                  ; g_flip_invSpacing
  00736:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  0073a:  37050010   lui       a0, 0x10000                     ; 0x10000000
  0073e:  3724fbff   lui       s0, 0xfffb2                     ; 0xFFFB2000
  00742:  ef20b04b   jal       0x33fc                          ; -> _IQ24mpy
  00746:  1304142d   addi      s0, s0, 0x2d1                   ; = 0xFFFB22D1
  0074a:  2295       c.add     a0, s0
  0074c:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00750:  23a4a184   sw        a0, -0x7b8(gp)                  ; g_flip_maxX
  00754:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00758:  37050011   lui       a0, 0x11000                     ; 0x11000000
  0075c:  ef20104a   jal       0x33fc                          ; -> _IQ24mpy
  00760:  2295       c.add     a0, s0
  00762:  b76a1000   lui       s5, 0x106                       ; 0x00106000
  00766:  373b0020   lui       s6, 0x20003                     ; 0x20003000 SRAM
  0076a:  23a2a184   sw        a0, -0x7bc(gp)                  ; g_flip_maxY
  0076e:  014a       c.li      s4, 0
  00770:  0144       c.li      s0, 0
  00772:  938ada24   addi      s5, s5, 0x24d                   ; = 0x0010624D
  00776:  b70b0010   lui       s7, 0x10000                     ; 0x10000000
  0077a:  130b0bed   addi      s6, s6, -0x130                  ; = 0x20002ED0 SRAM+0x2ED0
  0077e:  b729fbff   lui       s3, 0xfffb2                     ; 0xFFFB2000
  00782:  0149       c.li      s2, 0
  00784:  9389292d   addi      s3, s3, 0x2d2                   ; = 0xFFFB22D2
  00788:  d285       c.mv      a1, s4
  0078a:  6685       c.mv      a0, s9
  0078c:  ef201047   jal       0x33fc                          ; -> _IQ24mpy
  00790:  9316f901   slli      a3, s2, 0x1f
  00794:  b7e70400   lui       a5, 0x4e                        ; 0x0004E000
  00798:  13d7f641   srai      a4, a3, 0x1f
  0079c:  9387f7d2   addi      a5, a5, -0x2d1                  ; = 0x0004DD2F
  007a0:  f98f       c.and     a5, a4
  007a2:  b3045501   add       s1, a0, s5
  007a6:  93158901   slli      a1, s2, 0x18
  007aa:  6a85       c.mv      a0, s10
  007ac:  be94       c.add     s1, a5
  007ae:  ef20f044   jal       0x33fc                          ; -> _IQ24mpy
  007b2:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  007b6:  2a8c       c.mv      s8, a0
  007b8:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  007bc:  37050010   lui       a0, 0x10000                     ; 0x10000000
  007c0:  ef20d043   jal       0x33fc                          ; -> _IQ24mpy
  007c4:  4e95       c.add     a0, s3
  007c6:  63d8a402   bge       s1,a0, 0x7f6                    ; -> 0x7f6
  007ca:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  007ce:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  007d2:  37050011   lui       a0, 0x11000                     ; 0x11000000
  007d6:  ef207042   jal       0x33fc                          ; -> _IQ24mpy
  007da:  569c       c.add     s8, s5
  007dc:  4e95       c.add     a0, s3
  007de:  635cac00   bge       s8,a0, 0x7f6                    ; -> 0x7f6
  007e2:  93173400   slli      a5, s0, 3
  007e6:  da97       c.add     a5, s6
  007e8:  84c3       c.sw      s1, 0(a5)
  007ea:  93173400   slli      a5, s0, 3
  007ee:  da97       c.add     a5, s6
  007f0:  23a28701   sw        s8, 4(a5)
  007f4:  0504       c.addi    s0, 1
  007f6:  0509       c.addi    s2, 1
  007f8:  c947       c.li      a5, 0x12
  007fa:  6306f900   beq       s2,a5, 0x806                    ; -> 0x806
  007fe:  9307c008   addi      a5, zero, 0x8c
  00802:  e313f4f8   bne       s0,a5, 0x788                    ; -> 0x788
  00806:  63097a01   beq       s4,s7, 0x818                    ; -> 0x818
  0080a:  b7070001   lui       a5, 0x1000                      ; 0x01000000
  0080e:  3e9a       c.add     s4, a5
  00810:  9307c008   addi      a5, zero, 0x8c
  00814:  e315f4f6   bne       s0,a5, 0x77e                    ; -> 0x77e
  00818:  b7370020   lui       a5, 0x20003                     ; 0x20003000 SRAM
  0081c:  938707ed   addi      a5, a5, -0x130                  ; = 0x20002ED0 SRAM+0x2ED0
  00820:  0e04       c.slli    s0, 3
  00822:  37671000   lui       a4, 0x106                       ; 0x00106000
  00826:  3e94       c.add     s0, a5
  00828:  1307d724   addi      a4, a4, 0x24d                   ; = 0x0010624D
  0082c:  93870746   addi      a5, a5, 0x460                   ; = 0x20003330 SRAM+0x3330
  00830:  21a0       c.j       0x838                           ; -> 0x838
  00832:  18c0       c.sw      a4, 0(s0)
  00834:  58c0       c.sw      a4, 4(s0)
  00836:  2104       c.addi    s0, 8
  00838:  e31df4fe   bne       s0,a5, 0x832                    ; -> 0x832
  0083c:  6ff09f90   j         0x144                           ; -> 0x144

flip_integrate:
  00840:  eff29f8c   jal       t0, 0x108                       ; -> __riscv_save_10
  00844:  37340020   lui       s0, 0x20003                     ; 0x20003000 SRAM
  00848:  130404a7   addi      s0, s0, -0x590                  ; = 0x20002A70 SRAM+0x2A70
  0084c:  b7340020   lui       s1, 0x20003                     ; 0x20003000 SRAM
  00850:  376a1000   lui       s4, 0x106                       ; 0x00106000
  00854:  aa8c       c.mv      s9, a0
  00856:  2e8d       c.mv      s10, a1
  00858:  938404ed   addi      s1, s1, -0x130                  ; = 0x20002ED0 SRAM+0x2ED0
  0085c:  930a0446   addi      s5, s0, 0x460                   ; = 0x20002ED0 SRAM+0x2ED0
  00860:  130aca24   addi      s4, s4, 0x24c                   ; = 0x0010624C
  00864:  b7250400   lui       a1, 0x42                        ; 0x00042000
  00868:  93853589   addi      a1, a1, -0x76d                  ; = 0x00041893
  0086c:  6685       c.mv      a0, s9
  0086e:  ef20f038   jal       0x33fc                          ; -> _IQ24mpy
  00872:  1c40       c.lw      a5, 0(s0)                       ; SRAM+0x2A70
  00874:  b7250400   lui       a1, 0x42                        ; 0x00042000
  00878:  93853589   addi      a1, a1, -0x76d                  ; = 0x00041893
  0087c:  aa97       c.add     a5, a0
  0087e:  6a85       c.mv      a0, s10
  00880:  1cc0       c.sw      a5, 0(s0)                       ; SRAM+0x2A70
  00882:  ef20b037   jal       0x33fc                          ; -> _IQ24mpy
  00886:  5c40       c.lw      a5, 4(s0)                       ; SRAM+0x2A74
  00888:  b7250400   lui       a1, 0x42                        ; 0x00042000
  0088c:  93853589   addi      a1, a1, -0x76d                  ; = 0x00041893
  00890:  aa97       c.add     a5, a0
  00892:  0840       c.lw      a0, 0(s0)                       ; SRAM+0x2A70
  00894:  5cc0       c.sw      a5, 4(s0)                       ; SRAM+0x2A74
  00896:  ef207036   jal       0x33fc                          ; -> _IQ24mpy
  0089a:  9c40       c.lw      a5, 0(s1)                       ; SRAM+0x2ED0
  0089c:  b7250400   lui       a1, 0x42                        ; 0x00042000
  008a0:  93853589   addi      a1, a1, -0x76d                  ; = 0x00041893
  008a4:  aa97       c.add     a5, a0
  008a6:  4840       c.lw      a0, 4(s0)                       ; SRAM+0x2A74
  008a8:  9cc0       c.sw      a5, 0(s1)                       ; SRAM+0x2ED0
  008aa:  ef203035   jal       0x33fc                          ; -> _IQ24mpy
  008ae:  dc40       c.lw      a5, 4(s1)                       ; SRAM+0x2ED4
  008b0:  83a90400   lw        s3, 0(s1)                       ; SRAM+0x2ED0
  008b4:  3309f500   add       s2, a0, a5
  008b8:  23a22401   sw        s2, 4(s1)                       ; SRAM+0x2ED4
  008bc:  634e3a01   blt       s4,s3, 0x8d8                    ; -> 0x8d8
  008c0:  0840       c.lw      a0, 0(s0)                       ; SRAM+0x2A70
  008c2:  b7a519ff   lui       a1, 0xff19a                     ; 0xFF19A000
  008c6:  9385a599   addi      a1, a1, -0x666                  ; = 0xFF19999A
  008ca:  ef203033   jal       0x33fc                          ; -> _IQ24mpy
  008ce:  b7691000   lui       s3, 0x106                       ; 0x00106000
  008d2:  08c0       c.sw      a0, 0(s0)                       ; SRAM+0x2A70
  008d4:  9389d924   addi      s3, s3, 0x24d                   ; = 0x0010624D
  008d8:  03ac8184   lw        s8, -0x7b8(gp)                  ; g_flip_maxX
  008dc:  635b3c01   bge       s8,s3, 0x8f2                    ; -> 0x8f2
  008e0:  0840       c.lw      a0, 0(s0)                       ; SRAM+0x2A70
  008e2:  b7a519ff   lui       a1, 0xff19a                     ; 0xFF19A000
  008e6:  9385a599   addi      a1, a1, -0x666                  ; = 0xFF19999A
  008ea:  ef203031   jal       0x33fc                          ; -> _IQ24mpy
  008ee:  08c0       c.sw      a0, 0(s0)                       ; SRAM+0x2A70
  008f0:  e289       c.mv      s3, s8
  008f2:  634e2a01   blt       s4,s2, 0x90e                    ; -> 0x90e
  008f6:  4840       c.lw      a0, 4(s0)                       ; SRAM+0x2A74
  008f8:  b7a519ff   lui       a1, 0xff19a                     ; 0xFF19A000
  008fc:  9385a599   addi      a1, a1, -0x666                  ; = 0xFF19999A
  00900:  ef20d02f   jal       0x33fc                          ; -> _IQ24mpy
  00904:  37691000   lui       s2, 0x106                       ; 0x00106000
  00908:  48c0       c.sw      a0, 4(s0)                       ; SRAM+0x2A74
  0090a:  1309d924   addi      s2, s2, 0x24d                   ; = 0x0010624D
  0090e:  03ac4184   lw        s8, -0x7bc(gp)                  ; g_flip_maxY
  00912:  635b2c01   bge       s8,s2, 0x928                    ; -> 0x928
  00916:  4840       c.lw      a0, 4(s0)                       ; SRAM+0x2A74
  00918:  b7a519ff   lui       a1, 0xff19a                     ; 0xFF19A000
  0091c:  9385a599   addi      a1, a1, -0x666                  ; = 0xFF19999A
  00920:  ef20d02d   jal       0x33fc                          ; -> _IQ24mpy
  00924:  48c0       c.sw      a0, 4(s0)                       ; SRAM+0x2A74
  00926:  6289       c.mv      s2, s8
  00928:  23a03401   sw        s3, 0(s1)                       ; SRAM+0x2ED0
  0092c:  23a22401   sw        s2, 4(s1)                       ; SRAM+0x2ED4
  00930:  2104       c.addi    s0, 8                           ; = 0x20002A78 SRAM+0x2A78
  00932:  a104       c.addi    s1, 8                           ; = 0x20002ED8 SRAM+0x2ED8
  00934:  e31854f3   bne       s0,s5, 0x864                    ; -> 0x864
  00938:  6ff0df80   j         0x144                           ; -> 0x144

flip_push_apart:
  0093c:  eff24ffc   jal       t0, 0x100                       ; -> __riscv_save_12
  00940:  3971       c.addi16sp sp, -0x40
  00942:  93848194   addi      s1, gp, -0x6b8                  ; = 0x200001C8 SRAM+0x1C8
  00946:  2adc       c.swsp    a0, 0x38(sp)
  00948:  13063013   addi      a2, zero, 0x133
  0094c:  8145       c.li      a1, 0
  0094e:  2685       c.mv      a0, s1
  00950:  eff09f81   jal       0x168                           ; -> memset
  00954:  1389c18b   addi      s2, gp, -0x744                  ; = 0x2000013C SRAM+0x13C
  00958:  37340020   lui       s0, 0x20003                     ; 0x20003000 SRAM
  0095c:  130404ed   addi      s0, s0, -0x130                  ; = 0x20002ED0 SRAM+0x2ED0
  00960:  1306c008   addi      a2, zero, 0x8c
  00964:  8145       c.li      a1, 0
  00966:  4a85       c.mv      a0, s2
  00968:  eff01f80   jal       0x168                           ; -> memset
  0096c:  130b0446   addi      s6, s0, 0x460                   ; = 0x20003330 SRAM+0x3330
  00970:  a28a       c.mv      s5, s0
  00972:  c14b       c.li      s7, 0x10
  00974:  494c       c.li      s8, 0x12
  00976:  c54c       c.li      s9, 0x11
  00978:  83a50185   lw        a1, -0x7b0(gp)                  ; g_flip_invSpacing
  0097c:  03a50a00   lw        a0, 0(s5)
  00980:  ef20d027   jal       0x33fc                          ; -> _IQ24mpy
  00984:  aa89       c.mv      s3, a0
  00986:  83a50185   lw        a1, -0x7b0(gp)                  ; g_flip_invSpacing
  0098a:  03a54a00   lw        a0, 4(s5)
  0098e:  ef20f026   jal       0x33fc                          ; -> _IQ24mpy
  00992:  93d78941   srai      a5, s3, 0x18
  00996:  63dbfb14   bge       s7,a5, 0xaec                    ; -> 0xaec
  0099a:  c147       c.li      a5, 0x10
  0099c:  6185       c.srai    a0, 0x18
  0099e:  b3878703   mul       a5, a5, s8
  009a2:  63daac14   bge       s9,a0, 0xaf6                    ; -> 0xaf6
  009a6:  4545       c.li      a0, 0x11
  009a8:  aa97       c.add     a5, a0
  009aa:  a697       c.add     a5, s1
  009ac:  9823       xw.c.lbu  a4, 0x0(a5)
  009ae:  a10a       c.addi    s5, 8
  009b0:  0507       c.addi    a4, 1
  009b2:  98a3       xw.c.sb   a4, 0x0(a5)
  009b4:  e3926afd   bne       s5,s6, 0x978                    ; -> 0x978
  009b8:  93862413   addi      a3, s1, 0x132                   ; = 0x200002FA SRAM+0x2FA
  009bc:  a687       c.mv      a5, s1
  009be:  0147       c.li      a4, 0
  009c0:  9023       xw.c.lbu  a2, 0x0(a5)
  009c2:  8507       c.addi    a5, 1
  009c4:  3297       c.add     a4, a2
  009c6:  a38fe7fe   sb        a4, -1(a5)
  009ca:  e39bd7fe   bne       a5,a3, 0x9c0                    ; -> 0x9c0
  009ce:  2389e412   sb        a4, 0x132(s1)                   ; SRAM+0x2FA
  009d2:  228b       c.mv      s6, s0
  009d4:  814a       c.li      s5, 0
  009d6:  414c       c.li      s8, 0x10
  009d8:  c94c       c.li      s9, 0x12
  009da:  454d       c.li      s10, 0x11
  009dc:  930bc008   addi      s7, zero, 0x8c
  009e0:  83a50185   lw        a1, -0x7b0(gp)                  ; g_flip_invSpacing
  009e4:  03250b00   lw        a0, 0(s6)
  009e8:  ef205021   jal       0x33fc                          ; -> _IQ24mpy
  009ec:  aa89       c.mv      s3, a0
  009ee:  83a50185   lw        a1, -0x7b0(gp)                  ; g_flip_invSpacing
  009f2:  03254b00   lw        a0, 4(s6)
  009f6:  ef207020   jal       0x33fc                          ; -> _IQ24mpy
  009fa:  93d78941   srai      a5, s3, 0x18
  009fe:  6351fc10   bge       s8,a5, 0xb00                    ; -> 0xb00
  00a02:  c147       c.li      a5, 0x10
  00a04:  6185       c.srai    a0, 0x18
  00a06:  b3879703   mul       a5, a5, s9
  00a0a:  6350ad10   bge       s10,a0, 0xb0a                   ; -> 0xb0a
  00a0e:  4545       c.li      a0, 0x11
  00a10:  aa97       c.add     a5, a0
  00a12:  a697       c.add     a5, s1
  00a14:  9823       xw.c.lbu  a4, 0x0(a5)
  00a16:  210b       c.addi    s6, 8
  00a18:  7d17       c.addi    a4, -1
  00a1a:  1377f70f   andi      a4, a4, 0xff
  00a1e:  98a3       xw.c.sb   a4, 0x0(a5)
  00a20:  4a97       c.add     a4, s2
  00a22:  23005701   sb        s5, 0(a4)
  00a26:  850a       c.addi    s5, 1
  00a28:  e39c7afb   bne       s5,s7, 0x9e0                    ; -> 0x9e0
  00a2c:  b7e50400   lui       a1, 0x4e                        ; 0x0004E000
  00a30:  9385f5d2   addi      a1, a1, -0x2d1                  ; = 0x0004DD2F
  00a34:  37050002   lui       a0, 0x2000                      ; 0x02000000
  00a38:  ef20501c   jal       0x33fc                          ; -> _IQ24mpy
  00a3c:  aa85       c.mv      a1, a0
  00a3e:  2ace       c.swsp    a0, 0x1c(sp)
  00a40:  ef20d01b   jal       0x33fc                          ; -> _IQ24mpy
  00a44:  2ade       c.swsp    a0, 0x3c(sp)
  00a46:  014a       c.li      s4, 0
  00a48:  e257       c.lwsp    a5, 0x38(sp)
  00a4a:  6315fa0c   bne       s4,a5, 0xb14                    ; -> 0xb14
  00a4e:  b7340020   lui       s1, 0x20003                     ; 0x20003000 SRAM
  00a52:  938404a7   addi      s1, s1, -0x590                  ; = 0x20002A70 SRAM+0x2A70
  00a56:  376a1000   lui       s4, 0x106                       ; 0x00106000
  00a5a:  138b0446   addi      s6, s1, 0x460                   ; = 0x20002ED0 SRAM+0x2ED0
  00a5e:  130aca24   addi      s4, s4, 0x24c                   ; = 0x0010624C
  00a62:  83290400   lw        s3, 0(s0)                       ; SRAM+0x2ED0
  00a66:  03294400   lw        s2, 4(s0)                       ; SRAM+0x2ED4
  00a6a:  634e3a01   blt       s4,s3, 0xa86                    ; -> 0xa86
  00a6e:  8840       c.lw      a0, 0(s1)                       ; SRAM+0x2A70
  00a70:  b7a519ff   lui       a1, 0xff19a                     ; 0xFF19A000
  00a74:  9385a599   addi      a1, a1, -0x666                  ; = 0xFF19999A
  00a78:  ef205018   jal       0x33fc                          ; -> _IQ24mpy
  00a7c:  b7691000   lui       s3, 0x106                       ; 0x00106000
  00a80:  88c0       c.sw      a0, 0(s1)                       ; SRAM+0x2A70
  00a82:  9389d924   addi      s3, s3, 0x24d                   ; = 0x0010624D
  00a86:  83aa8184   lw        s5, -0x7b8(gp)                  ; g_flip_maxX
  00a8a:  63db3a01   bge       s5,s3, 0xaa0                    ; -> 0xaa0
  00a8e:  8840       c.lw      a0, 0(s1)                       ; SRAM+0x2A70
  00a90:  b7a519ff   lui       a1, 0xff19a                     ; 0xFF19A000
  00a94:  9385a599   addi      a1, a1, -0x666                  ; = 0xFF19999A
  00a98:  ef205016   jal       0x33fc                          ; -> _IQ24mpy
  00a9c:  88c0       c.sw      a0, 0(s1)                       ; SRAM+0x2A70
  00a9e:  d689       c.mv      s3, s5
  00aa0:  634e2a01   blt       s4,s2, 0xabc                    ; -> 0xabc
  00aa4:  c840       c.lw      a0, 4(s1)                       ; SRAM+0x2A74
  00aa6:  b7a519ff   lui       a1, 0xff19a                     ; 0xFF19A000
  00aaa:  9385a599   addi      a1, a1, -0x666                  ; = 0xFF19999A
  00aae:  ef20f014   jal       0x33fc                          ; -> _IQ24mpy
  00ab2:  37691000   lui       s2, 0x106                       ; 0x00106000
  00ab6:  c8c0       c.sw      a0, 4(s1)                       ; SRAM+0x2A74
  00ab8:  1309d924   addi      s2, s2, 0x24d                   ; = 0x0010624D
  00abc:  83aa4184   lw        s5, -0x7bc(gp)                  ; g_flip_maxY
  00ac0:  63db2a01   bge       s5,s2, 0xad6                    ; -> 0xad6
  00ac4:  c840       c.lw      a0, 4(s1)                       ; SRAM+0x2A74
  00ac6:  b7a519ff   lui       a1, 0xff19a                     ; 0xFF19A000
  00aca:  9385a599   addi      a1, a1, -0x666                  ; = 0xFF19999A
  00ace:  ef20f012   jal       0x33fc                          ; -> _IQ24mpy
  00ad2:  c8c0       c.sw      a0, 4(s1)                       ; SRAM+0x2A74
  00ad4:  5689       c.mv      s2, s5
  00ad6:  23203401   sw        s3, 0(s0)                       ; SRAM+0x2ED0
  00ada:  23222401   sw        s2, 4(s0)                       ; SRAM+0x2ED4
  00ade:  a104       c.addi    s1, 8                           ; = 0x20002A78 SRAM+0x2A78
  00ae0:  2104       c.addi    s0, 8                           ; = 0x20002ED8 SRAM+0x2ED8
  00ae2:  e39064f9   bne       s1,s6, 0xa62                    ; -> 0xa62
  00ae6:  2161       c.addi16sp sp, 0x40
  00ae8:  6ff08fe5   j         0x140                           ; -> 0x140
  00aec:  13c7f7ff   not       a4, a5
  00af0:  7d87       c.srai    a4, 0x1f
  00af2:  f98f       c.and     a5, a4
  00af4:  65b5       c.j       0x99c                           ; -> 0x99c
  00af6:  1347f5ff   not       a4, a0
  00afa:  7d87       c.srai    a4, 0x1f
  00afc:  798d       c.and     a0, a4
  00afe:  6db5       c.j       0x9a8                           ; -> 0x9a8
  00b00:  13c7f7ff   not       a4, a5
  00b04:  7d87       c.srai    a4, 0x1f
  00b06:  f98f       c.and     a5, a4
  00b08:  f5bd       c.j       0xa04                           ; -> 0xa04
  00b0a:  1347f5ff   not       a4, a0
  00b0e:  7d87       c.srai    a4, 0x1f
  00b10:  798d       c.and     a0, a4
  00b12:  fdbd       c.j       0xa10                           ; -> 0xa10
  00b14:  228c       c.mv      s8, s0
  00b16:  8149       c.li      s3, 0
  00b18:  83270c00   lw        a5, 0(s8)
  00b1c:  3eca       c.swsp    a5, 0x14(sp)
  00b1e:  83274c00   lw        a5, 4(s8)
  00b22:  5245       c.lwsp    a0, 0x14(sp)
  00b24:  3ecc       c.swsp    a5, 0x18(sp)
  00b26:  83a50185   lw        a1, -0x7b0(gp)                  ; g_flip_invSpacing
  00b2a:  ef20300d   jal       0x33fc                          ; -> _IQ24mpy
  00b2e:  935b8541   srai      s7, a0, 0x18
  00b32:  c147       c.li      a5, 0x10
  00b34:  63d67707   bge       a5,s7, 0xba0                    ; -> 0xba0
  00b38:  be8b       c.mv      s7, a5
  00b3a:  83a50185   lw        a1, -0x7b0(gp)                  ; g_flip_invSpacing
  00b3e:  6245       c.lwsp    a0, 0x18(sp)
  00b40:  ef20d00b   jal       0x33fc                          ; -> _IQ24mpy
  00b44:  93578541   srai      a5, a0, 0x18
  00b48:  c546       c.li      a3, 0x11
  00b4a:  63d1f606   bge       a3,a5, 0xbac                    ; -> 0xbac
  00b4e:  b687       c.mv      a5, a3
  00b50:  de86       c.mv      a3, s7
  00b52:  63437001   bgtz      s7, 0xb58                       ; -> 0xb58
  00b56:  8546       c.li      a3, 1
  00b58:  138df6ff   addi      s10, a3, -1
  00b5c:  3e86       c.mv      a2, a5
  00b5e:  6343f000   bgtz      a5, 0xb64                       ; -> 0xb64
  00b62:  0546       c.li      a2, 1
  00b64:  1307f6ff   addi      a4, a2, -1
  00b68:  3ad2       c.swsp    a4, 0x24(sp)
  00b6a:  bd45       c.li      a1, 0xf
  00b6c:  63d37501   bge       a1,s7, 0xb72                    ; -> 0xb72
  00b70:  ae8b       c.mv      s7, a1
  00b72:  13871b00   addi      a4, s7, 1
  00b76:  3ad4       c.swsp    a4, 0x28(sp)
  00b78:  4147       c.li      a4, 0x10
  00b7a:  6353f700   bge       a4,a5, 0xb80                    ; -> 0xb80
  00b7e:  ba87       c.mv      a5, a4
  00b80:  8507       c.addi    a5, 1
  00b82:  3ed6       c.swsp    a5, 0x2c(sp)
  00b84:  b387c400   add       a5, s1, a2
  00b88:  3eda       c.swsp    a5, 0x34(sp)
  00b8a:  a257       c.lwsp    a5, 0x28(sp)
  00b8c:  63caa70f   blt       a5,s10, 0xc80                   ; -> 0xc80
  00b90:  c947       c.li      a5, 0x12
  00b92:  3308fd02   mul       a6, s10, a5
  00b96:  d257       c.lwsp    a5, 0x34(sp)
  00b98:  925b       c.lwsp    s7, 0x24(sp)
  00b9a:  b38c0701   add       s9, a5, a6
  00b9e:  35a0       c.j       0xbca                           ; -> 0xbca
  00ba0:  93c7fbff   not       a5, s7
  00ba4:  fd87       c.srai    a5, 0x1f
  00ba6:  b3fbfb00   and       s7, s7, a5
  00baa:  41bf       c.j       0xb3a                           ; -> 0xb3a
  00bac:  93c6f7ff   not       a3, a5
  00bb0:  fd86       c.srai    a3, 0x1f
  00bb2:  f58f       c.and     a5, a3
  00bb4:  71bf       c.j       0xb50                           ; -> 0xb50
  00bb6:  83c70c00   lbu       a5, 0(s9)
  00bba:  83cdfcff   lbu       s11, -1(s9)
  00bbe:  3ed8       c.swsp    a5, 0x30(sp)
  00bc0:  c257       c.lwsp    a5, 0x30(sp)
  00bc2:  63e9fd00   bltu      s11,a5, 0xbd4                   ; -> 0xbd4
  00bc6:  850b       c.addi    s7, 1
  00bc8:  850c       c.addi    s9, 1
  00bca:  b257       c.lwsp    a5, 0x2c(sp)
  00bcc:  e3d577ff   bge       a5,s7, 0xbb6                    ; -> 0xbb6
  00bd0:  050d       c.addi    s10, 1
  00bd2:  65bf       c.j       0xb8a                           ; -> 0xb8a
  00bd4:  b307b901   add       a5, s2, s11
  00bd8:  9c23       xw.c.lbu  a5, 0x0(a5)
  00bda:  6381370b   beq       a5,s3, 0xc7c                    ; -> 0xc7c
  00bde:  13963700   slli      a2, a5, 3
  00be2:  330bc400   add       s6, s0, a2
  00be6:  83250b00   lw        a1, 0(s6)
  00bea:  d247       c.lwsp    a5, 0x14(sp)
  00bec:  1106       c.addi    a2, 4
  00bee:  b30ac400   add       s5, s0, a2
  00bf2:  b387f540   sub       a5, a1, a5
  00bf6:  3ec6       c.swsp    a5, 0xc(sp)
  00bf8:  83a50a00   lw        a1, 0(s5)
  00bfc:  e247       c.lwsp    a5, 0x18(sp)
  00bfe:  b387f540   sub       a5, a1, a5
  00c02:  b245       c.lwsp    a1, 0xc(sp)
  00c04:  3ec8       c.swsp    a5, 0x10(sp)
  00c06:  2e85       c.mv      a0, a1
  00c08:  ef20407f   jal       0x33fc                          ; -> _IQ24mpy
  00c0c:  c245       c.lwsp    a1, 0x10(sp)
  00c0e:  2ad0       c.swsp    a0, 0x20(sp)
  00c10:  2e85       c.mv      a0, a1
  00c12:  ef20a07e   jal       0x33fc                          ; -> _IQ24mpy
  00c16:  8257       c.lwsp    a5, 0x20(sp)
  00c18:  3e95       c.add     a0, a5
  00c1a:  2dc1       c.beqz    a0, 0xc7c                       ; -> 0xc7c
  00c1c:  f257       c.lwsp    a5, 0x3c(sp)
  00c1e:  63cfa704   blt       a5,a0, 0xc7c                    ; -> 0xc7c
  00c22:  ef20a07e   jal       0x340c                          ; -> _IQ24sqrt
  00c26:  f247       c.lwsp    a5, 0x1c(sp)
  00c28:  2ad0       c.swsp    a0, 0x20(sp)
  00c2a:  b385a740   sub       a1, a5, a0
  00c2e:  37058000   lui       a0, 0x800                       ; 0x00800000
  00c32:  ef20a07c   jal       0x33fc                          ; -> _IQ24mpy
  00c36:  8255       c.lwsp    a1, 0x20(sp)
  00c38:  ef20e06b   jal       0x32f6                          ; -> _IQ24div
  00c3c:  aa85       c.mv      a1, a0
  00c3e:  2ad0       c.swsp    a0, 0x20(sp)
  00c40:  3245       c.lwsp    a0, 0xc(sp)
  00c42:  ef20a07b   jal       0x33fc                          ; -> _IQ24mpy
  00c46:  8255       c.lwsp    a1, 0x20(sp)
  00c48:  2ac6       c.swsp    a0, 0xc(sp)
  00c4a:  4245       c.lwsp    a0, 0x10(sp)
  00c4c:  ef20007b   jal       0x33fc                          ; -> _IQ24mpy
  00c50:  83250c00   lw        a1, 0(s8)
  00c54:  324e       c.lwsp    t3, 0xc(sp)
  00c56:  b385c541   sub       a1, a1, t3
  00c5a:  2320bc00   sw        a1, 0(s8)
  00c5e:  83254c00   lw        a1, 4(s8)
  00c62:  898d       c.sub     a1, a0
  00c64:  2322bc00   sw        a1, 4(s8)
  00c68:  83250b00   lw        a1, 0(s6)
  00c6c:  f295       c.add     a1, t3
  00c6e:  2320bb00   sw        a1, 0(s6)
  00c72:  83a70a00   lw        a5, 0(s5)
  00c76:  aa97       c.add     a5, a0
  00c78:  23a0fa00   sw        a5, 0(s5)
  00c7c:  850d       c.addi    s11, 1
  00c7e:  89b7       c.j       0xbc0                           ; -> 0xbc0
  00c80:  8509       c.addi    s3, 1
  00c82:  9307c008   addi      a5, zero, 0x8c
  00c86:  210c       c.addi    s8, 8
  00c88:  e398f9e8   bne       s3,a5, 0xb18                    ; -> 0xb18
  00c8c:  050a       c.addi    s4, 1
  00c8e:  6dbb       c.j       0xa48                           ; -> 0xa48

flip_update_density:
  00c90:  eff20fc7   jal       t0, 0x100                       ; -> __riscv_save_12
  00c94:  13848107   addi      s0, gp, 0x78                    ; = 0x200008F8 SRAM+0x8F8
  00c98:  4111       c.addi    sp, -0x10
  00c9a:  1306804c   addi      a2, zero, 0x4c8
  00c9e:  8145       c.li      a1, 0
  00ca0:  2285       c.mv      a0, s0
  00ca2:  eff06fcc   jal       0x168                           ; -> memset
  00ca6:  83a70185   lw        a5, -0x7b0(gp)                  ; g_flip_invSpacing
  00caa:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00cae:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00cb2:  37058000   lui       a0, 0x800                       ; 0x00800000
  00cb6:  b7340020   lui       s1, 0x20003                     ; 0x20003000 SRAM
  00cba:  3ec0       c.swsp    a5, 0(sp)
  00cbc:  938404ed   addi      s1, s1, -0x130                  ; = 0x20002ED0 SRAM+0x2ED0
  00cc0:  ef20c073   jal       0x33fc                          ; -> _IQ24mpy
  00cc4:  37890b00   lui       s2, 0xb8                        ; 0x000B8000
  00cc8:  2a8a       c.mv      s4, a0
  00cca:  938a0446   addi      s5, s1, 0x460                   ; = 0x20003330 SRAM+0x3330
  00cce:  1309d951   addi      s2, s2, 0x51d                   ; = 0x000B851D
  00cd2:  3d4b       c.li      s6, 0xf
  00cd4:  c14b       c.li      s7, 0x10
  00cd6:  b7090001   lui       s3, 0x1000                      ; 0x01000000
  00cda:  03ac0400   lw        s8, 0(s1)                       ; SRAM+0x2ED0
  00cde:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00ce2:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00ce6:  37050010   lui       a0, 0x10000                     ; 0x10000000
  00cea:  378d0b00   lui       s10, 0xb8                       ; 0x000B8000
  00cee:  ef20e070   jal       0x33fc                          ; -> _IQ24mpy
  00cf2:  130ded51   addi      s10, s10, 0x51e                 ; = 0x000B851E
  00cf6:  63568901   bge       s2,s8, 0xd02                    ; -> 0xd02
  00cfa:  628d       c.mv      s10, s8
  00cfc:  63538501   bge       a0,s8, 0xd02                    ; -> 0xd02
  00d00:  2a8d       c.mv      s10, a0
  00d02:  03ac4400   lw        s8, 4(s1)                       ; SRAM+0x2ED4
  00d06:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00d0a:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00d0e:  37050011   lui       a0, 0x11000                     ; 0x11000000
  00d12:  b78c0b00   lui       s9, 0xb8                        ; 0x000B8000
  00d16:  ef20606e   jal       0x33fc                          ; -> _IQ24mpy
  00d1a:  938cec51   addi      s9, s9, 0x51e                   ; = 0x000B851E
  00d1e:  63568901   bge       s2,s8, 0xd2a                    ; -> 0xd2a
  00d22:  e28c       c.mv      s9, s8
  00d24:  63538501   bge       a0,s8, 0xd2a                    ; -> 0xd2a
  00d28:  aa8c       c.mv      s9, a0
  00d2a:  8245       c.lwsp    a1, 0(sp)
  00d2c:  330d4d41   sub       s10, s10, s4
  00d30:  6a85       c.mv      a0, s10
  00d32:  ef20a06c   jal       0x33fc                          ; -> _IQ24mpy
  00d36:  8245       c.lwsp    a1, 0(sp)
  00d38:  b38c4c41   sub       s9, s9, s4
  00d3c:  935d8541   srai      s11, a0, 0x18
  00d40:  6685       c.mv      a0, s9
  00d42:  ef20a06b   jal       0x33fc                          ; -> _IQ24mpy
  00d46:  635cbb0f   bge       s6,s11, 0xe3e                   ; -> 0xe3e
  00d4a:  bd4d       c.li      s11, 0xf
  00d4c:  135c8541   srai      s8, a0, 0x18
  00d50:  63dd8b0f   bge       s7,s8, 0xe4a                    ; -> 0xe4a
  00d54:  414c       c.li      s8, 0x10
  00d56:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00d5a:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00d5e:  13958d01   slli      a0, s11, 0x18
  00d62:  ef20a069   jal       0x33fc                          ; -> _IQ24mpy
  00d66:  8245       c.lwsp    a1, 0(sp)
  00d68:  3305ad40   sub       a0, s10, a0
  00d6c:  a104       c.addi    s1, 8                           ; = 0x20002ED8 SRAM+0x2ED8
  00d6e:  ef20e068   jal       0x33fc                          ; -> _IQ24mpy
  00d72:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00d76:  2ac2       c.swsp    a0, 4(sp)
  00d78:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00d7c:  13158c01   slli      a0, s8, 0x18
  00d80:  ef20c067   jal       0x33fc                          ; -> _IQ24mpy
  00d84:  8245       c.lwsp    a1, 0(sp)
  00d86:  3385ac40   sub       a0, s9, a0
  00d8a:  ef202067   jal       0x33fc                          ; -> _IQ24mpy
  00d8e:  9247       c.lwsp    a5, 4(sp)
  00d90:  b385a940   sub       a1, s3, a0
  00d94:  2ac4       c.swsp    a0, 8(sp)
  00d96:  338df940   sub       s10, s3, a5
  00d9a:  6a85       c.mv      a0, s10
  00d9c:  2ec6       c.swsp    a1, 0xc(sp)
  00d9e:  ef20e065   jal       0x33fc                          ; -> _IQ24mpy
  00da2:  c947       c.li      a5, 0x12
  00da4:  b38dfd02   mul       s11, s11, a5
  00da8:  b245       c.lwsp    a1, 0xc(sp)
  00daa:  b3878d01   add       a5, s11, s8
  00dae:  8a07       c.slli    a5, 2
  00db0:  a297       c.add     a5, s0
  00db2:  9843       c.lw      a4, 0(a5)
  00db4:  938c2d01   addi      s9, s11, 0x12
  00db8:  2a97       c.add     a4, a0
  00dba:  1245       c.lwsp    a0, 4(sp)
  00dbc:  98c3       c.sw      a4, 0(a5)
  00dbe:  ef20e063   jal       0x33fc                          ; -> _IQ24mpy
  00dc2:  b3079c01   add       a5, s8, s9
  00dc6:  8a07       c.slli    a5, 2
  00dc8:  a297       c.add     a5, s0
  00dca:  9843       c.lw      a4, 0(a5)
  00dcc:  a245       c.lwsp    a1, 8(sp)
  00dce:  050c       c.addi    s8, 1
  00dd0:  2a97       c.add     a4, a0
  00dd2:  1245       c.lwsp    a0, 4(sp)
  00dd4:  e29c       c.add     s9, s8
  00dd6:  8a0c       c.slli    s9, 2
  00dd8:  98c3       c.sw      a4, 0(a5)
  00dda:  a29c       c.add     s9, s0
  00ddc:  ef200062   jal       0x33fc                          ; -> _IQ24mpy
  00de0:  83a70c00   lw        a5, 0(s9)
  00de4:  a245       c.lwsp    a1, 8(sp)
  00de6:  aa97       c.add     a5, a0
  00de8:  6a85       c.mv      a0, s10
  00dea:  23a0fc00   sw        a5, 0(s9)
  00dee:  ef20e060   jal       0x33fc                          ; -> _IQ24mpy
  00df2:  b3878d01   add       a5, s11, s8
  00df6:  8a07       c.slli    a5, 2
  00df8:  a297       c.add     a5, s0
  00dfa:  9843       c.lw      a4, 0(a5)
  00dfc:  2a97       c.add     a4, a0
  00dfe:  98c3       c.sw      a4, 0(a5)
  00e00:  e39d54ed   bne       s1,s5, 0xcda                    ; -> 0xcda
  00e04:  03a5c184   lw        a0, -0x7b4(gp)                  ; g_flip_restDensity
  00e08:  05e9       c.bnez    a0, 0xe38                       ; -> 0xe38
  00e0a:  8147       c.li      a5, 0
  00e0c:  8145       c.li      a1, 0
  00e0e:  1387c1a7   addi      a4, gp, -0x584                  ; = 0x200002FC SRAM+0x2FC
  00e12:  93062013   addi      a3, zero, 0x132
  00e16:  3386e700   add       a2, a5, a4
  00e1a:  1022       xw.c.lbu  a2, 0x0(a2)
  00e1c:  01e6       c.bnez    a2, 0xe24                       ; -> 0xe24
  00e1e:  1040       c.lw      a2, 0(s0)                       ; SRAM+0x8F8
  00e20:  8505       c.addi    a1, 1
  00e22:  3295       c.add     a0, a2
  00e24:  8507       c.addi    a5, 1
  00e26:  1104       c.addi    s0, 4                           ; = 0x200008FC SRAM+0x8FC
  00e28:  e397d7fe   bne       a5,a3, 0xe16                    ; -> 0xe16
  00e2c:  91c5       c.beqz    a1, 0xe38                       ; -> 0xe38
  00e2e:  e205       c.slli    a1, 0x18
  00e30:  ef20604c   jal       0x32f6                          ; -> _IQ24div
  00e34:  23a6a184   sw        a0, -0x7b4(gp)                  ; g_flip_restDensity
  00e38:  4101       c.addi    sp, 0x10
  00e3a:  6ff06fb0   j         0x140                           ; -> 0x140
  00e3e:  93c7fdff   not       a5, s11
  00e42:  fd87       c.srai    a5, 0x1f
  00e44:  b3fdfd00   and       s11, s11, a5
  00e48:  11b7       c.j       0xd4c                           ; -> 0xd4c
  00e4a:  9347fcff   not       a5, s8
  00e4e:  fd87       c.srai    a5, 0x1f
  00e50:  337cfc00   and       s8, s8, a5
  00e54:  09b7       c.j       0xd56                           ; -> 0xd56

flip_transfer_to_grid:
  00e56:  eff2afaa   jal       t0, 0x100                       ; -> __riscv_save_12
  00e5a:  b7270020   lui       a5, 0x20002                     ; 0x20002000 SRAM
  00e5e:  9387875a   addi      a5, a5, 0x5a8                   ; = 0x200025A8 SRAM+0x25A8
  00e62:  3971       c.addi16sp sp, -0x40
  00e64:  1306804c   addi      a2, zero, 0x4c8
  00e68:  8145       c.li      a1, 0
  00e6a:  3e85       c.mv      a0, a5
  00e6c:  3ec6       c.swsp    a5, 0xc(sp)
  00e6e:  eff0afaf   jal       0x168                           ; -> memset
  00e72:  b7270020   lui       a5, 0x20002                     ; 0x20002000 SRAM
  00e76:  9387070e   addi      a5, a5, 0xe0                    ; = 0x200020E0 SRAM+0x20E0
  00e7a:  3e85       c.mv      a0, a5
  00e7c:  1306804c   addi      a2, zero, 0x4c8
  00e80:  8145       c.li      a1, 0
  00e82:  37140020   lui       s0, 0x20001                     ; 0x20001000 SRAM
  00e86:  3ec8       c.swsp    a5, 0x10(sp)
  00e88:  13048428   addi      s0, s0, 0x288                   ; = 0x20001288 SRAM+0x1288
  00e8c:  eff0cfad   jal       0x168                           ; -> memset
  00e90:  1306804c   addi      a2, zero, 0x4c8
  00e94:  8145       c.li      a1, 0
  00e96:  2285       c.mv      a0, s0
  00e98:  eff00fad   jal       0x168                           ; -> memset
  00e9c:  b7170020   lui       a5, 0x20001                     ; 0x20001000 SRAM
  00ea0:  938707dc   addi      a5, a5, -0x240                  ; = 0x20000DC0 SRAM+0xDC0
  00ea4:  1306804c   addi      a2, zero, 0x4c8
  00ea8:  3e85       c.mv      a0, a5
  00eaa:  8145       c.li      a1, 0
  00eac:  3ece       c.swsp    a5, 0x1c(sp)
  00eae:  eff0afab   jal       0x168                           ; -> memset
  00eb2:  b7070020   lui       a5, 0x20000                     ; 0x20000000 g_cfg_hi
  00eb6:  93870743   addi      a5, a5, 0x430                   ; = 0x20000430 SRAM+0x430
  00eba:  8146       c.li      a3, 0
  00ebc:  9389c1a7   addi      s3, gp, -0x584                  ; = 0x200002FC SRAM+0x2FC
  00ec0:  13062013   addi      a2, zero, 0x132
  00ec4:  9843       c.lw      a4, 0(a5)                       ; SRAM+0x430
  00ec6:  b3853601   add       a1, a3, s3
  00eca:  8506       c.addi    a3, 1
  00ecc:  13371700   seqz      a4, a4
  00ed0:  0507       c.addi    a4, 1
  00ed2:  98a1       xw.c.sb   a4, 0x0(a1)
  00ed4:  9107       c.addi    a5, 4                           ; = 0x20000434 SRAM+0x434
  00ed6:  e397c6fe   bne       a3,a2, 0xec4                    ; -> 0xec4
  00eda:  37390020   lui       s2, 0x20003                     ; 0x20003000 SRAM
  00ede:  130909ed   addi      s2, s2, -0x130                  ; = 0x20002ED0 SRAM+0x2ED0
  00ee2:  4a8a       c.mv      s4, s2
  00ee4:  c14b       c.li      s7, 0x10
  00ee6:  454c       c.li      s8, 0x11
  00ee8:  494b       c.li      s6, 0x12
  00eea:  83a50185   lw        a1, -0x7b0(gp)                  ; g_flip_invSpacing
  00eee:  03250a00   lw        a0, 0(s4)
  00ef2:  ef20a050   jal       0x33fc                          ; -> _IQ24mpy
  00ef6:  aa84       c.mv      s1, a0
  00ef8:  83a50185   lw        a1, -0x7b0(gp)                  ; g_flip_invSpacing
  00efc:  03254a00   lw        a0, 4(s4)
  00f00:  ef20c04f   jal       0x33fc                          ; -> _IQ24mpy
  00f04:  93d78441   srai      a5, s1, 0x18
  00f08:  63d8fb2c   bge       s7,a5, 0x11d8                   ; -> 0x11d8
  00f0c:  c147       c.li      a5, 0x10
  00f0e:  6185       c.srai    a0, 0x18
  00f10:  6359ac2c   bge       s8,a0, 0x11e2                   ; -> 0x11e2
  00f14:  4545       c.li      a0, 0x11
  00f16:  b3876703   mul       a5, a5, s6
  00f1a:  210a       c.addi    s4, 8
  00f1c:  ce97       c.add     a5, s3
  00f1e:  aa97       c.add     a5, a0
  00f20:  23800700   sb        zero, 0(a5)
  00f24:  b7370020   lui       a5, 0x20003                     ; 0x20003000 SRAM
  00f28:  93870733   addi      a5, a5, 0x330                   ; = 0x20003330 SRAM+0x3330
  00f2c:  e31ffafa   bne       s4,a5, 0xeea                    ; -> 0xeea
  00f30:  83a70185   lw        a5, -0x7b0(gp)                  ; g_flip_invSpacing
  00f34:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00f38:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00f3c:  37058000   lui       a0, 0x800                       ; 0x00800000
  00f40:  3ec2       c.swsp    a5, 4(sp)
  00f42:  ef20a04b   jal       0x33fc                          ; -> _IQ24mpy
  00f46:  b7370020   lui       a5, 0x20003                     ; 0x20003000 SRAM
  00f4a:  938b07a7   addi      s7, a5, -0x590                  ; = 0x20002A70 SRAM+0x2A70
  00f4e:  b7270020   lui       a5, 0x20002                     ; 0x20002000 SRAM
  00f52:  938787c1   addi      a5, a5, -0x3e8                  ; = 0x20001C18 SRAM+0x1C18
  00f56:  3ed8       c.swsp    a5, 0x30(sp)
  00f58:  b244       c.lwsp    s1, 0xc(sp)
  00f5a:  b7170020   lui       a5, 0x20001                     ; 0x20001000 SRAM
  00f5e:  378b0b00   lui       s6, 0xb8                        ; 0x000B8000
  00f62:  93870775   addi      a5, a5, 0x750                   ; = 0x20001750 SRAM+0x1750
  00f66:  2ad0       c.swsp    a0, 0x20(sp)
  00f68:  aa8d       c.mv      s11, a0
  00f6a:  014c       c.li      s8, 0
  00f6c:  02cc       c.swsp    zero, 0x18(sp)
  00f6e:  130bdb51   addi      s6, s6, 0x51d                   ; = 0x000B851D
  00f72:  3eda       c.swsp    a5, 0x34(sp)
  00f74:  de8a       c.mv      s5, s7
  00f76:  4a8a       c.mv      s4, s2
  00f78:  832c0a00   lw        s9, 0(s4)
  00f7c:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00f80:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00f84:  37050010   lui       a0, 0x10000                     ; 0x10000000
  00f88:  378d0b00   lui       s10, 0xb8                       ; 0x000B8000
  00f8c:  ef200047   jal       0x33fc                          ; -> _IQ24mpy
  00f90:  130ded51   addi      s10, s10, 0x51e                 ; = 0x000B851E
  00f94:  63569b01   bge       s6,s9, 0xfa0                    ; -> 0xfa0
  00f98:  668d       c.mv      s10, s9
  00f9a:  63539501   bge       a0,s9, 0xfa0                    ; -> 0xfa0
  00f9e:  2a8d       c.mv      s10, a0
  00fa0:  83274a00   lw        a5, 4(s4)
  00fa4:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  00fa8:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  00fac:  37050011   lui       a0, 0x11000                     ; 0x11000000
  00fb0:  3ec4       c.swsp    a5, 8(sp)
  00fb2:  ef20a044   jal       0x33fc                          ; -> _IQ24mpy
  00fb6:  a247       c.lwsp    a5, 8(sp)
  00fb8:  b78c0b00   lui       s9, 0xb8                        ; 0x000B8000
  00fbc:  938cec51   addi      s9, s9, 0x51e                   ; = 0x000B851E
  00fc0:  6356fb00   bge       s6,a5, 0xfcc                    ; -> 0xfcc
  00fc4:  be8c       c.mv      s9, a5
  00fc6:  6353f500   bge       a0,a5, 0xfcc                    ; -> 0xfcc
  00fca:  aa8c       c.mv      s9, a0
  00fcc:  e247       c.lwsp    a5, 0x18(sp)
  00fce:  9245       c.lwsp    a1, 4(sp)
  00fd0:  330dfd40   sub       s10, s10, a5
  00fd4:  6a85       c.mv      a0, s10
  00fd6:  ef206042   jal       0x33fc                          ; -> _IQ24mpy
  00fda:  9245       c.lwsp    a1, 4(sp)
  00fdc:  b387bc41   sub       a5, s9, s11
  00fe0:  2ac4       c.swsp    a0, 8(sp)
  00fe2:  3e85       c.mv      a0, a5
  00fe4:  3eca       c.swsp    a5, 0x14(sp)
  00fe6:  ef206041   jal       0x33fc                          ; -> _IQ24mpy
  00fea:  a247       c.lwsp    a5, 8(sp)
  00fec:  13d78741   srai      a4, a5, 0x18
  00ff0:  bd47       c.li      a5, 0xf
  00ff2:  63d0e720   bge       a5,a4, 0x11f2                   ; -> 0x11f2
  00ff6:  3e87       c.mv      a4, a5
  00ff8:  935c8541   srai      s9, a0, 0x18
  00ffc:  c147       c.li      a5, 0x10
  00ffe:  63df971f   bge       a5,s9, 0x11fc                   ; -> 0x11fc
  01002:  be8c       c.mv      s9, a5
  01004:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  01008:  13158701   slli      a0, a4, 0x18
  0100c:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  01010:  3adc       c.swsp    a4, 0x38(sp)
  01012:  ef20a03e   jal       0x33fc                          ; -> _IQ24mpy
  01016:  9245       c.lwsp    a1, 4(sp)
  01018:  3305ad40   sub       a0, s10, a0
  0101c:  210a       c.addi    s4, 8
  0101e:  ef20e03d   jal       0x33fc                          ; -> _IQ24mpy
  01022:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  01026:  2ac4       c.swsp    a0, 8(sp)
  01028:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  0102c:  13958c01   slli      a0, s9, 0x18
  01030:  ef20c03c   jal       0x33fc                          ; -> _IQ24mpy
  01034:  d247       c.lwsp    a5, 0x14(sp)
  01036:  9245       c.lwsp    a1, 4(sp)
  01038:  a10a       c.addi    s5, 8
  0103a:  3385a740   sub       a0, a5, a0
  0103e:  ef20e03b   jal       0x33fc                          ; -> _IQ24mpy
  01042:  2247       c.lwsp    a4, 8(sp)
  01044:  b7070001   lui       a5, 0x1000                      ; 0x01000000
  01048:  b385a740   sub       a1, a5, a0
  0104c:  338de740   sub       s10, a5, a4
  01050:  2aca       c.swsp    a0, 0x14(sp)
  01052:  6a85       c.mv      a0, s10
  01054:  2ed4       c.swsp    a1, 0x28(sp)
  01056:  ef20603a   jal       0x33fc                          ; -> _IQ24mpy
  0105a:  a255       c.lwsp    a1, 0x28(sp)
  0105c:  2ad2       c.swsp    a0, 0x24(sp)
  0105e:  2245       c.lwsp    a0, 8(sp)
  01060:  ef20c039   jal       0x33fc                          ; -> _IQ24mpy
  01064:  d245       c.lwsp    a1, 0x14(sp)
  01066:  2ad4       c.swsp    a0, 0x28(sp)
  01068:  2245       c.lwsp    a0, 8(sp)
  0106a:  ef202039   jal       0x33fc                          ; -> _IQ24mpy
  0106e:  d245       c.lwsp    a1, 0x14(sp)
  01070:  2ad6       c.swsp    a0, 0x2c(sp)
  01072:  6a85       c.mv      a0, s10
  01074:  ef208038   jal       0x33fc                          ; -> _IQ24mpy
  01078:  83a78aff   lw        a5, -8(s5)
  0107c:  6257       c.lwsp    a4, 0x38(sp)
  0107e:  9255       c.lwsp    a1, 0x24(sp)
  01080:  3ec4       c.swsp    a5, 8(sp)
  01082:  c947       c.li      a5, 0x12
  01084:  3307f702   mul       a4, a4, a5
  01088:  2aca       c.swsp    a0, 0x14(sp)
  0108a:  2245       c.lwsp    a0, 8(sp)
  0108c:  330df700   add       s10, a4, a5
  01090:  33069701   add       a2, a4, s9
  01094:  b386ac01   add       a3, s9, s10
  01098:  93871c00   addi      a5, s9, 1
  0109c:  b30cf700   add       s9, a4, a5
  010a0:  3e9d       c.add     s10, a5
  010a2:  32de       c.swsp    a2, 0x3c(sp)
  010a4:  36dc       c.swsp    a3, 0x38(sp)
  010a6:  ef206035   jal       0x33fc                          ; -> _IQ24mpy
  010aa:  7256       c.lwsp    a2, 0x3c(sp)
  010ac:  9256       c.lwsp    a3, 0x24(sp)
  010ae:  a255       c.lwsp    a1, 0x28(sp)
  010b0:  93172600   slli      a5, a2, 2
  010b4:  3386f400   add       a2, s1, a5
  010b8:  1842       c.lw      a4, 0(a2)
  010ba:  a297       c.add     a5, s0
  010bc:  2a97       c.add     a4, a0
  010be:  18c2       c.sw      a4, 0(a2)
  010c0:  9843       c.lw      a4, 0(a5)
  010c2:  2245       c.lwsp    a0, 8(sp)
  010c4:  3697       c.add     a4, a3
  010c6:  98c3       c.sw      a4, 0(a5)
  010c8:  ef204033   jal       0x33fc                          ; -> _IQ24mpy
  010cc:  e256       c.lwsp    a3, 0x38(sp)
  010ce:  b255       c.lwsp    a1, 0x2c(sp)
  010d0:  93972600   slli      a5, a3, 2
  010d4:  b386f400   add       a3, s1, a5
  010d8:  9842       c.lw      a4, 0(a3)
  010da:  a297       c.add     a5, s0
  010dc:  2a97       c.add     a4, a0
  010de:  98c2       c.sw      a4, 0(a3)
  010e0:  9843       c.lw      a4, 0(a5)
  010e2:  a256       c.lwsp    a3, 0x28(sp)
  010e4:  2245       c.lwsp    a0, 8(sp)
  010e6:  3697       c.add     a4, a3
  010e8:  98c3       c.sw      a4, 0(a5)
  010ea:  ef202031   jal       0x33fc                          ; -> _IQ24mpy
  010ee:  93172d00   slli      a5, s10, 2
  010f2:  b386f400   add       a3, s1, a5
  010f6:  9842       c.lw      a4, 0(a3)
  010f8:  a297       c.add     a5, s0
  010fa:  d245       c.lwsp    a1, 0x14(sp)
  010fc:  2a97       c.add     a4, a0
  010fe:  98c2       c.sw      a4, 0(a3)
  01100:  9843       c.lw      a4, 0(a5)
  01102:  b256       c.lwsp    a3, 0x2c(sp)
  01104:  2245       c.lwsp    a0, 8(sp)
  01106:  3697       c.add     a4, a3
  01108:  98c3       c.sw      a4, 0(a5)
  0110a:  ef20202f   jal       0x33fc                          ; -> _IQ24mpy
  0110e:  13972c00   slli      a4, s9, 2
  01112:  b386e400   add       a3, s1, a4
  01116:  9c42       c.lw      a5, 0(a3)
  01118:  2297       c.add     a4, s0
  0111a:  aa97       c.add     a5, a0
  0111c:  9cc2       c.sw      a5, 0(a3)
  0111e:  1c43       c.lw      a5, 0(a4)
  01120:  d246       c.lwsp    a3, 0x14(sp)
  01122:  b697       c.add     a5, a3
  01124:  1cc3       c.sw      a5, 0(a4)
  01126:  b7370020   lui       a5, 0x20003                     ; 0x20003000 SRAM
  0112a:  93870733   addi      a5, a5, 0x330                   ; = 0x20003330 SRAM+0x3330
  0112e:  e315fae4   bne       s4,a5, 0xf78                    ; -> 0xf78
  01132:  014a       c.li      s4, 0
  01134:  930c804c   addi      s9, zero, 0x4c8
  01138:  b3074401   add       a5, s0, s4
  0113c:  8c43       c.lw      a1, 0(a5)
  0113e:  635ab000   blez      a1, 0x1152                      ; -> 0x1152
  01142:  b38a4401   add       s5, s1, s4
  01146:  03a50a00   lw        a0, 0(s5)
  0114a:  ef20c01a   jal       0x32f6                          ; -> _IQ24div
  0114e:  23a0aa00   sw        a0, 0(s5)
  01152:  110a       c.addi    s4, 4
  01154:  e3129aff   bne       s4,s9, 0x1138                   ; -> 0x1138
  01158:  4e85       c.mv      a0, s3
  0115a:  0147       c.li      a4, 0
  0115c:  8145       c.li      a1, 0
  0115e:  c54e       c.li      t4, 0x11
  01160:  c257       c.lwsp    a5, 0x30(sp)
  01162:  aa86       c.mv      a3, a0
  01164:  0146       c.li      a2, 0
  01166:  330ef700   add       t3, a4, a5
  0116a:  b247       c.lwsp    a5, 0xc(sp)
  0116c:  3383e700   add       t1, a5, a4
  01170:  d257       c.lwsp    a5, 0x34(sp)
  01172:  b308f700   add       a7, a4, a5
  01176:  c247       c.lwsp    a5, 0x10(sp)
  01178:  3388e700   add       a6, a5, a4
  0117c:  03cf0600   lbu       t5, 0(a3)
  01180:  8147       c.li      a5, 0
  01182:  791f       c.addi    t5, -2
  01184:  133f1f00   seqz      t5, t5
  01188:  63100c08   bnez      s8, 0x1208                      ; -> 0x1208
  0118c:  91c5       c.beqz    a1, 0x1198                      ; -> 0x1198
  0118e:  83c7e6fe   lbu       a5, -0x12(a3)
  01192:  f917       c.addi    a5, -2
  01194:  93b71700   seqz      a5, a5
  01198:  b3e7e701   or        a5, a5, t5
  0119c:  89c7       c.beqz    a5, 0x11a6                      ; -> 0x11a6
  0119e:  83270e00   lw        a5, 0(t3)
  011a2:  2320f300   sw        a5, 0(t1)
  011a6:  0506       c.addi    a2, 1
  011a8:  c947       c.li      a5, 0x12
  011aa:  8506       c.addi    a3, 1
  011ac:  110e       c.addi    t3, 4
  011ae:  1103       c.addi    t1, 4
  011b0:  9108       c.addi    a7, 4
  011b2:  1108       c.addi    a6, 4
  011b4:  e314f6fc   bne       a2,a5, 0x117c                   ; -> 0x117c
  011b8:  8505       c.addi    a1, 1
  011ba:  3295       c.add     a0, a2
  011bc:  13078704   addi      a4, a4, 0x48
  011c0:  e390d5fb   bne       a1,t4, 0x1160                   ; -> 0x1160
  011c4:  e28d       c.mv      s11, s8
  011c6:  054c       c.li      s8, 1
  011c8:  7244       c.lwsp    s0, 0x1c(sp)
  011ca:  c244       c.lwsp    s1, 0x10(sp)
  011cc:  910b       c.addi    s7, 4                           ; = 0x20002A74 SRAM+0x2A74
  011ce:  639f8d01   bne       s11,s8, 0x11ec                  ; -> 0x11ec
  011d2:  2161       c.addi16sp sp, 0x40
  011d4:  6fe0dff6   j         0x140                           ; -> 0x140
  011d8:  13c7f7ff   not       a4, a5
  011dc:  7d87       c.srai    a4, 0x1f
  011de:  f98f       c.and     a5, a4
  011e0:  3db3       c.j       0xf0e                           ; -> 0xf0e
  011e2:  1347f5ff   not       a4, a0
  011e6:  7d87       c.srai    a4, 0x1f
  011e8:  798d       c.and     a0, a4
  011ea:  35b3       c.j       0xf16                           ; -> 0xf16
  011ec:  8257       c.lwsp    a5, 0x20(sp)
  011ee:  3ecc       c.swsp    a5, 0x18(sp)
  011f0:  51b3       c.j       0xf74                           ; -> 0xf74
  011f2:  9347f7ff   not       a5, a4
  011f6:  fd87       c.srai    a5, 0x1f
  011f8:  7d8f       c.and     a4, a5
  011fa:  fdbb       c.j       0xff8                           ; -> 0xff8
  011fc:  93c6fcff   not       a3, s9
  01200:  fd86       c.srai    a3, 0x1f
  01202:  b3fcdc00   and       s9, s9, a3
  01206:  fdbb       c.j       0x1004                          ; -> 0x1004
  01208:  11c6       c.beqz    a2, 0x1214                      ; -> 0x1214
  0120a:  83c7f6ff   lbu       a5, -1(a3)
  0120e:  f917       c.addi    a5, -2
  01210:  93b71700   seqz      a5, a5
  01214:  b3e7e701   or        a5, a5, t5
  01218:  d9d7       c.beqz    a5, 0x11a6                      ; -> 0x11a6
  0121a:  83a70800   lw        a5, 0(a7)
  0121e:  2320f800   sw        a5, 0(a6)
  01222:  51b7       c.j       0x11a6                          ; -> 0x11a6

flip_solve_incompressibility:
  01224:  efe2dfed   jal       t0, 0x100                       ; -> __riscv_save_12
  01228:  0111       c.addi    sp, -0x20
  0122a:  b7270020   lui       a5, 0x20002                     ; 0x20002000 SRAM
  0122e:  938d875a   addi      s11, a5, 0x5a8                  ; = 0x200025A8 SRAM+0x25A8
  01232:  2acc       c.swsp    a0, 0x18(sp)
  01234:  37250020   lui       a0, 0x20002                     ; 0x20002000 SRAM
  01238:  1306804c   addi      a2, zero, 0x4c8
  0123c:  ee85       c.mv      a1, s11
  0123e:  130585c1   addi      a0, a0, -0x3e8                  ; = 0x20001C18 SRAM+0x1C18
  01242:  efe07ff3   jal       0x178                           ; -> memcpy
  01246:  b7270020   lui       a5, 0x20002                     ; 0x20002000 SRAM
  0124a:  9387070e   addi      a5, a5, 0xe0                    ; = 0x200020E0 SRAM+0x20E0
  0124e:  37150020   lui       a0, 0x20001                     ; 0x20001000 SRAM
  01252:  1306804c   addi      a2, zero, 0x4c8
  01256:  be85       c.mv      a1, a5
  01258:  13050575   addi      a0, a0, 0x750                   ; = 0x20001750 SRAM+0x1750
  0125c:  b7040020   lui       s1, 0x20000                     ; 0x20000000 g_cfg_hi
  01260:  3eca       c.swsp    a5, 0x14(sp)
  01262:  014a       c.li      s4, 0
  01264:  efe05ff1   jal       0x178                           ; -> memcpy
  01268:  93840443   addi      s1, s1, 0x430                   ; = 0x20000430 SRAM+0x430
  0126c:  13898107   addi      s2, gp, 0x78                    ; = 0x200008F8 SRAM+0x8F8
  01270:  e247       c.lwsp    a5, 0x18(sp)
  01272:  6315fa00   bne       s4,a5, 0x127c                   ; -> 0x127c
  01276:  0561       c.addi16sp sp, 0x20
  01278:  6fe09fec   j         0x140                           ; -> 0x140
  0127c:  494d       c.li      s10, 0x12
  0127e:  9389c1a7   addi      s3, gp, -0x584                  ; = 0x200002FC SRAM+0x2FC
  01282:  5247       c.lwsp    a4, 0x14(sp)
  01284:  6a84       c.mv      s0, s10
  01286:  93172400   slli      a5, s0, 2
  0128a:  490d       c.addi    s10, 0x12
  0128c:  b38c9700   add       s9, a5, s1
  01290:  338cfd00   add       s8, s11, a5
  01294:  b30bf700   add       s7, a4, a5
  01298:  338b2701   add       s6, a5, s2
  0129c:  854a       c.li      s5, 1
  0129e:  4e94       c.add     s0, s3
  012a0:  b3075401   add       a5, s0, s5
  012a4:  9c23       xw.c.lbu  a5, 0x0(a5)
  012a6:  e9e7       c.bnez    a5, 0x1370                      ; -> 0x1370
  012a8:  83a7ccfb   lw        a5, -0x44(s9)
  012ac:  3ec2       c.swsp    a5, 4(sp)
  012ae:  83a7cc04   lw        a5, 0x4c(s9)
  012b2:  3ec4       c.swsp    a5, 8(sp)
  012b4:  83a70c00   lw        a5, 0(s9)
  012b8:  2247       c.lwsp    a4, 8(sp)
  012ba:  3ec6       c.swsp    a5, 0xc(sp)
  012bc:  83a78c00   lw        a5, 8(s9)
  012c0:  3ec8       c.swsp    a5, 0x10(sp)
  012c2:  9247       c.lwsp    a5, 4(sp)
  012c4:  3383e700   add       t1, a5, a4
  012c8:  b247       c.lwsp    a5, 0xc(sp)
  012ca:  3e93       c.add     t1, a5
  012cc:  c247       c.lwsp    a5, 0x10(sp)
  012ce:  3e93       c.add     t1, a5
  012d0:  6300030a   beqz      t1, 0x1370                      ; -> 0x1370
  012d4:  83254c00   lw        a1, 4(s8)
  012d8:  8327cc04   lw        a5, 0x4c(s8)
  012dc:  8d8f       c.sub     a5, a1
  012de:  83a58b00   lw        a1, 8(s7)
  012e2:  ae97       c.add     a5, a1
  012e4:  83a54b00   lw        a1, 4(s7)
  012e8:  8d8f       c.sub     a5, a1
  012ea:  83a5c184   lw        a1, -0x7b4(gp)                  ; g_flip_restDensity
  012ee:  6350b002   blez      a1, 0x130e                      ; -> 0x130e
  012f2:  03254b00   lw        a0, 4(s6)
  012f6:  0d8d       c.sub     a0, a1
  012f8:  635ba000   blez      a0, 0x130e                      ; -> 0x130e
  012fc:  b7050001   lui       a1, 0x1000                      ; 0x01000000
  01300:  1ace       c.swsp    t1, 0x1c(sp)
  01302:  3ec0       c.swsp    a5, 0(sp)
  01304:  ef20800f   jal       0x33fc                          ; -> _IQ24mpy
  01308:  8247       c.lwsp    a5, 0(sp)
  0130a:  7243       c.lwsp    t1, 0x1c(sp)
  0130c:  898f       c.sub     a5, a0
  0130e:  9a85       c.mv      a1, t1
  01310:  3e85       c.mv      a0, a5
  01312:  ef10507e   jal       0x32f6                          ; -> _IQ24div
  01316:  b765e601   lui       a1, 0x1e66                      ; 0x01E66000
  0131a:  93856566   addi      a1, a1, 0x666                   ; = 0x01E66666
  0131e:  3305a040   neg       a0, a0
  01322:  ef20a00d   jal       0x33fc                          ; -> _IQ24mpy
  01326:  aa85       c.mv      a1, a0
  01328:  2ac0       c.swsp    a0, 0(sp)
  0132a:  1245       c.lwsp    a0, 4(sp)
  0132c:  ef20000d   jal       0x33fc                          ; -> _IQ24mpy
  01330:  83274c00   lw        a5, 4(s8)
  01334:  8245       c.lwsp    a1, 0(sp)
  01336:  898f       c.sub     a5, a0
  01338:  2245       c.lwsp    a0, 8(sp)
  0133a:  2322fc00   sw        a5, 4(s8)
  0133e:  ef20e00b   jal       0x33fc                          ; -> _IQ24mpy
  01342:  8327cc04   lw        a5, 0x4c(s8)
  01346:  8245       c.lwsp    a1, 0(sp)
  01348:  aa97       c.add     a5, a0
  0134a:  3245       c.lwsp    a0, 0xc(sp)
  0134c:  2326fc04   sw        a5, 0x4c(s8)
  01350:  ef20c00a   jal       0x33fc                          ; -> _IQ24mpy
  01354:  83a74b00   lw        a5, 4(s7)
  01358:  8245       c.lwsp    a1, 0(sp)
  0135a:  898f       c.sub     a5, a0
  0135c:  4245       c.lwsp    a0, 0x10(sp)
  0135e:  23a2fb00   sw        a5, 4(s7)
  01362:  ef20a009   jal       0x33fc                          ; -> _IQ24mpy
  01366:  83a78b00   lw        a5, 8(s7)
  0136a:  aa97       c.add     a5, a0
  0136c:  23a4fb00   sw        a5, 8(s7)
  01370:  850a       c.addi    s5, 1
  01372:  c547       c.li      a5, 0x11
  01374:  910c       c.addi    s9, 4
  01376:  110c       c.addi    s8, 4
  01378:  910b       c.addi    s7, 4
  0137a:  110b       c.addi    s6, 4
  0137c:  e392faf2   bne       s5,a5, 0x12a0                   ; -> 0x12a0
  01380:  93070012   addi      a5, zero, 0x120
  01384:  e31ffdee   bne       s10,a5, 0x1282                  ; -> 0x1282
  01388:  050a       c.addi    s4, 1
  0138a:  ddb5       c.j       0x1270                          ; -> 0x1270

flip_transfer_to_particles:
  0138c:  efe25fd7   jal       t0, 0x100                       ; -> __riscv_save_12
  01390:  83a70185   lw        a5, -0x7b0(gp)                  ; g_flip_invSpacing
  01394:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  01398:  1d71       c.addi16sp sp, -0x60
  0139a:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  0139e:  37058000   lui       a0, 0x800                       ; 0x00800000
  013a2:  3ec6       c.swsp    a5, 0xc(sp)
  013a4:  ef208005   jal       0x33fc                          ; -> _IQ24mpy
  013a8:  b7370020   lui       a5, 0x20003                     ; 0x20003000 SRAM
  013ac:  938707a7   addi      a5, a5, -0x590                  ; = 0x20002A70 SRAM+0x2A70
  013b0:  3eca       c.swsp    a5, 0x14(sp)
  013b2:  b72b0020   lui       s7, 0x20002                     ; 0x20002000 SRAM
  013b6:  b7270020   lui       a5, 0x20002                     ; 0x20002000 SRAM
  013ba:  2ada       c.swsp    a0, 0x34(sp)
  013bc:  2ac8       c.swsp    a0, 0x10(sp)
  013be:  02d6       c.swsp    zero, 0x2c(sp)
  013c0:  138d87c1   addi      s10, a5, -0x3e8                 ; = 0x20001C18 SRAM+0x1C18
  013c4:  938b8b5a   addi      s7, s7, 0x5a8                   ; = 0x200025A8 SRAM+0x25A8
  013c8:  02d4       c.swsp    zero, 0x28(sp)
  013ca:  494c       c.li      s8, 0x12
  013cc:  1389c1a7   addi      s2, gp, -0x584                  ; = 0x200002FC SRAM+0x2FC
  013d0:  854d       c.li      s11, 1
  013d2:  b7870b00   lui       a5, 0xb8                        ; 0x000B8000
  013d6:  d24c       c.lwsp    s9, 0x14(sp)
  013d8:  373b0020   lui       s6, 0x20003                     ; 0x20003000 SRAM
  013dc:  9387d751   addi      a5, a5, 0x51d                   ; = 0x000B851D
  013e0:  130b0bed   addi      s6, s6, -0x130                  ; = 0x20002ED0 SRAM+0x2ED0
  013e4:  3ed8       c.swsp    a5, 0x30(sp)
  013e6:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  013ea:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  013ee:  37050010   lui       a0, 0x10000                     ; 0x10000000
  013f2:  03240b00   lw        s0, 0(s6)                       ; SRAM+0x2ED0
  013f6:  ef206000   jal       0x33fc                          ; -> _IQ24mpy
  013fa:  c257       c.lwsp    a5, 0x30(sp)
  013fc:  b7840b00   lui       s1, 0xb8                        ; 0x000B8000
  01400:  9384e451   addi      s1, s1, 0x51e                   ; = 0x000B851E
  01404:  63d68700   bge       a5,s0, 0x1410                   ; -> 0x1410
  01408:  a284       c.mv      s1, s0
  0140a:  63538500   bge       a0,s0, 0x1410                   ; -> 0x1410
  0140e:  aa84       c.mv      s1, a0
  01410:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  01414:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  01418:  37050011   lui       a0, 0x11000                     ; 0x11000000
  0141c:  83294b00   lw        s3, 4(s6)                       ; SRAM+0x2ED4
  01420:  ef10d07d   jal       0x33fc                          ; -> _IQ24mpy
  01424:  c257       c.lwsp    a5, 0x30(sp)
  01426:  37840b00   lui       s0, 0xb8                        ; 0x000B8000
  0142a:  1304e451   addi      s0, s0, 0x51e                   ; = 0x000B851E
  0142e:  63d63701   bge       a5,s3, 0x143a                   ; -> 0x143a
  01432:  4e84       c.mv      s0, s3
  01434:  63533501   bge       a0,s3, 0x143a                   ; -> 0x143a
  01438:  2a84       c.mv      s0, a0
  0143a:  a257       c.lwsp    a5, 0x28(sp)
  0143c:  b245       c.lwsp    a1, 0xc(sp)
  0143e:  9d8c       c.sub     s1, a5
  01440:  2685       c.mv      a0, s1
  01442:  ef10b07b   jal       0x33fc                          ; -> _IQ24mpy
  01446:  935a8541   srai      s5, a0, 0x18
  0144a:  bd47       c.li      a5, 0xf
  0144c:  63df572d   bge       a5,s5, 0x172a                   ; -> 0x172a
  01450:  be8a       c.mv      s5, a5
  01452:  c247       c.lwsp    a5, 0x10(sp)
  01454:  b245       c.lwsp    a1, 0xc(sp)
  01456:  1d8c       c.sub     s0, a5
  01458:  2285       c.mv      a0, s0
  0145a:  ef10307a   jal       0x33fc                          ; -> _IQ24mpy
  0145e:  135a8541   srai      s4, a0, 0x18
  01462:  c147       c.li      a5, 0x10
  01464:  63d9472d   bge       a5,s4, 0x1736                   ; -> 0x1736
  01468:  3e8a       c.mv      s4, a5
  0146a:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  0146e:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  01472:  13958a01   slli      a0, s5, 0x18
  01476:  ef107078   jal       0x33fc                          ; -> _IQ24mpy
  0147a:  b245       c.lwsp    a1, 0xc(sp)
  0147c:  3385a440   sub       a0, s1, a0
  01480:  ef10d077   jal       0x33fc                          ; -> _IQ24mpy
  01484:  b7850b00   lui       a1, 0xb8                        ; 0x000B8000
  01488:  aa89       c.mv      s3, a0
  0148a:  9385e551   addi      a1, a1, 0x51e                   ; = 0x000B851E
  0148e:  13158a01   slli      a0, s4, 0x18
  01492:  ef10b076   jal       0x33fc                          ; -> _IQ24mpy
  01496:  b245       c.lwsp    a1, 0xc(sp)
  01498:  3305a440   sub       a0, s0, a0
  0149c:  ef101076   jal       0x33fc                          ; -> _IQ24mpy
  014a0:  b7070001   lui       a5, 0x1000                      ; 0x01000000
  014a4:  b3843741   sub       s1, a5, s3
  014a8:  b385a740   sub       a1, a5, a0
  014ac:  2a84       c.mv      s0, a0
  014ae:  2685       c.mv      a0, s1
  014b0:  2ece       c.swsp    a1, 0x1c(sp)
  014b2:  ef10b074   jal       0x33fc                          ; -> _IQ24mpy
  014b6:  f245       c.lwsp    a1, 0x1c(sp)
  014b8:  2acc       c.swsp    a0, 0x18(sp)
  014ba:  4e85       c.mv      a0, s3
  014bc:  ef101074   jal       0x33fc                          ; -> _IQ24mpy
  014c0:  2ace       c.swsp    a0, 0x1c(sp)
  014c2:  a285       c.mv      a1, s0
  014c4:  4e85       c.mv      a0, s3
  014c6:  ef107073   jal       0x33fc                          ; -> _IQ24mpy
  014ca:  2ad0       c.swsp    a0, 0x20(sp)
  014cc:  a285       c.mv      a1, s0
  014ce:  2685       c.mv      a0, s1
  014d0:  ef10d072   jal       0x33fc                          ; -> _IQ24mpy
  014d4:  c947       c.li      a5, 0x12
  014d6:  b38afa02   mul       s5, s5, a5
  014da:  2ad2       c.swsp    a0, 0x24(sp)
  014dc:  b7040001   lui       s1, 0x1000                      ; 0x01000000
  014e0:  33864a01   add       a2, s5, s4
  014e4:  b305c900   add       a1, s2, a2
  014e8:  8c21       xw.c.lbu  a1, 0x0(a1)
  014ea:  3387fa00   add       a4, s5, a5
  014ee:  b306ea00   add       a3, s4, a4
  014f2:  050a       c.addi    s4, 1
  014f4:  5297       c.add     a4, s4
  014f6:  b3874a01   add       a5, s5, s4
  014fa:  639db501   bne       a1,s11, 0x1514                  ; -> 0x1514
  014fe:  b3058641   sub       a1, a2, s8
  01502:  8144       c.li      s1, 0
  01504:  63c80500   bltz      a1, 0x1514                      ; -> 0x1514
  01508:  ca95       c.add     a1, s2
  0150a:  8421       xw.c.lbu  s1, 0x0(a1)
  0150c:  fd14       c.addi    s1, -1
  0150e:  b3349000   snez      s1, s1
  01512:  e204       c.slli    s1, 0x18
  01514:  b305d900   add       a1, s2, a3
  01518:  8c21       xw.c.lbu  a1, 0x0(a1)
  0151a:  370a0001   lui       s4, 0x1000                      ; 0x01000000
  0151e:  639bb501   bne       a1,s11, 0x1534                  ; -> 0x1534
  01522:  b3858641   sub       a1, a3, s8
  01526:  ca95       c.add     a1, s2
  01528:  03ca0500   lbu       s4, 0(a1)
  0152c:  7d1a       c.addi    s4, -1
  0152e:  333a4001   snez      s4, s4
  01532:  620a       c.slli    s4, 0x18
  01534:  b305e900   add       a1, s2, a4
  01538:  8c21       xw.c.lbu  a1, 0x0(a1)
  0153a:  b7090001   lui       s3, 0x1000                      ; 0x01000000
  0153e:  639bb501   bne       a1,s11, 0x1554                  ; -> 0x1554
  01542:  b3058741   sub       a1, a4, s8
  01546:  ca95       c.add     a1, s2
  01548:  83c90500   lbu       s3, 0(a1)
  0154c:  fd19       c.addi    s3, -1
  0154e:  b3393001   snez      s3, s3
  01552:  e209       c.slli    s3, 0x18
  01554:  b305f900   add       a1, s2, a5
  01558:  8c21       xw.c.lbu  a1, 0x0(a1)
  0155a:  37040001   lui       s0, 0x1000                      ; 0x01000000
  0155e:  639db501   bne       a1,s11, 0x1578                  ; -> 0x1578
  01562:  b3858741   sub       a1, a5, s8
  01566:  0144       c.li      s0, 0
  01568:  63c80500   bltz      a1, 0x1578                      ; -> 0x1578
  0156c:  ca95       c.add     a1, s2
  0156e:  8021       xw.c.lbu  s0, 0x0(a1)
  01570:  7d14       c.addi    s0, -1
  01572:  33348000   snez      s0, s0
  01576:  6204       c.slli    s0, 0x18
  01578:  e245       c.lwsp    a1, 0x18(sp)
  0157a:  2685       c.mv      a0, s1
  0157c:  bece       c.swsp    a5, 0x5c(sp)
  0157e:  bac0       c.swsp    a4, 0x40(sp)
  01580:  36de       c.swsp    a3, 0x3c(sp)
  01582:  32dc       c.swsp    a2, 0x38(sp)
  01584:  ef109067   jal       0x33fc                          ; -> _IQ24mpy
  01588:  f245       c.lwsp    a1, 0x1c(sp)
  0158a:  aa8a       c.mv      s5, a0
  0158c:  5285       c.mv      a0, s4
  0158e:  ef10f066   jal       0x33fc                          ; -> _IQ24mpy
  01592:  8255       c.lwsp    a1, 0x20(sp)
  01594:  aa9a       c.add     s5, a0
  01596:  4e85       c.mv      a0, s3
  01598:  ef105066   jal       0x33fc                          ; -> _IQ24mpy
  0159c:  9255       c.lwsp    a1, 0x24(sp)
  0159e:  aa9a       c.add     s5, a0
  015a0:  2285       c.mv      a0, s0
  015a2:  ef10b065   jal       0x33fc                          ; -> _IQ24mpy
  015a6:  aa9a       c.add     s5, a0
  015a8:  63515015   blez      s5, 0x16ea                      ; -> 0x16ea
  015ac:  6256       c.lwsp    a2, 0x38(sp)
  015ae:  6245       c.lwsp    a0, 0x18(sp)
  015b0:  0a06       c.slli    a2, 2
  015b2:  b38ecb00   add       t4, s7, a2
  015b6:  83a50e00   lw        a1, 0(t4)
  015ba:  b2cc       c.swsp    a2, 0x58(sp)
  015bc:  f6ca       c.swsp    t4, 0x54(sp)
  015be:  ef10f063   jal       0x33fc                          ; -> _IQ24mpy
  015c2:  aa85       c.mv      a1, a0
  015c4:  2685       c.mv      a0, s1
  015c6:  ef107063   jal       0x33fc                          ; -> _IQ24mpy
  015ca:  f256       c.lwsp    a3, 0x3c(sp)
  015cc:  2adc       c.swsp    a0, 0x38(sp)
  015ce:  7245       c.lwsp    a0, 0x1c(sp)
  015d0:  8a06       c.slli    a3, 2
  015d2:  338edb00   add       t3, s7, a3
  015d6:  83250e00   lw        a1, 0(t3)
  015da:  b6c8       c.swsp    a3, 0x50(sp)
  015dc:  f2c6       c.swsp    t3, 0x4c(sp)
  015de:  ef10f061   jal       0x33fc                          ; -> _IQ24mpy
  015e2:  aa85       c.mv      a1, a0
  015e4:  5285       c.mv      a0, s4
  015e6:  ef107061   jal       0x33fc                          ; -> _IQ24mpy
  015ea:  0647       c.lwsp    a4, 0x40(sp)
  015ec:  e257       c.lwsp    a5, 0x38(sp)
  015ee:  0a07       c.slli    a4, 2
  015f0:  3383eb00   add       t1, s7, a4
  015f4:  83250300   lw        a1, 0(t1)
  015f8:  3388a700   add       a6, a5, a0
  015fc:  0255       c.lwsp    a0, 0x20(sp)
  015fe:  bac4       c.swsp    a4, 0x48(sp)
  01600:  9ac2       c.swsp    t1, 0x44(sp)
  01602:  42dc       c.swsp    a6, 0x38(sp)
  01604:  ef10905f   jal       0x33fc                          ; -> _IQ24mpy
  01608:  aa85       c.mv      a1, a0
  0160a:  4e85       c.mv      a0, s3
  0160c:  ef10105f   jal       0x33fc                          ; -> _IQ24mpy
  01610:  f647       c.lwsp    a5, 0x5c(sp)
  01612:  6258       c.lwsp    a6, 0x38(sp)
  01614:  8a07       c.slli    a5, 2
  01616:  b388fb00   add       a7, s7, a5
  0161a:  83a50800   lw        a1, 0(a7)
  0161e:  2a98       c.add     a6, a0
  01620:  1255       c.lwsp    a0, 0x24(sp)
  01622:  bec0       c.swsp    a5, 0x40(sp)
  01624:  46de       c.swsp    a7, 0x3c(sp)
  01626:  42dc       c.swsp    a6, 0x38(sp)
  01628:  ef10505d   jal       0x33fc                          ; -> _IQ24mpy
  0162c:  aa85       c.mv      a1, a0
  0162e:  2285       c.mv      a0, s0
  01630:  ef10d05c   jal       0x33fc                          ; -> _IQ24mpy
  01634:  6258       c.lwsp    a6, 0x38(sp)
  01636:  d685       c.mv      a1, s5
  01638:  4295       c.add     a0, a6
  0163a:  ef10d04b   jal       0x32f6                          ; -> _IQ24div
  0163e:  6646       c.lwsp    a2, 0x58(sp)
  01640:  d64e       c.lwsp    t4, 0x54(sp)
  01642:  2adc       c.swsp    a0, 0x38(sp)
  01644:  6a96       c.add     a2, s10
  01646:  83a50e00   lw        a1, 0(t4)
  0164a:  1042       c.lw      a2, 0(a2)
  0164c:  6245       c.lwsp    a0, 0x18(sp)
  0164e:  918d       c.sub     a1, a2
  01650:  ef10d05a   jal       0x33fc                          ; -> _IQ24mpy
  01654:  aa85       c.mv      a1, a0
  01656:  2685       c.mv      a0, s1
  01658:  ef10505a   jal       0x33fc                          ; -> _IQ24mpy
  0165c:  c646       c.lwsp    a3, 0x50(sp)
  0165e:  364e       c.lwsp    t3, 0x4c(sp)
  01660:  aa84       c.mv      s1, a0
  01662:  ea96       c.add     a3, s10
  01664:  83250e00   lw        a1, 0(t3)
  01668:  9442       c.lw      a3, 0(a3)
  0166a:  7245       c.lwsp    a0, 0x1c(sp)
  0166c:  958d       c.sub     a1, a3
  0166e:  ef10f058   jal       0x33fc                          ; -> _IQ24mpy
  01672:  aa85       c.mv      a1, a0
  01674:  5285       c.mv      a0, s4
  01676:  ef107058   jal       0x33fc                          ; -> _IQ24mpy
  0167a:  2647       c.lwsp    a4, 0x48(sp)
  0167c:  1643       c.lwsp    t1, 0x44(sp)
  0167e:  aa94       c.add     s1, a0
  01680:  6a97       c.add     a4, s10
  01682:  83250300   lw        a1, 0(t1)
  01686:  1843       c.lw      a4, 0(a4)
  01688:  0255       c.lwsp    a0, 0x20(sp)
  0168a:  998d       c.sub     a1, a4
  0168c:  ef101057   jal       0x33fc                          ; -> _IQ24mpy
  01690:  aa85       c.mv      a1, a0
  01692:  4e85       c.mv      a0, s3
  01694:  ef109056   jal       0x33fc                          ; -> _IQ24mpy
  01698:  8647       c.lwsp    a5, 0x40(sp)
  0169a:  f258       c.lwsp    a7, 0x3c(sp)
  0169c:  aa94       c.add     s1, a0
  0169e:  ea97       c.add     a5, s10
  016a0:  83a50800   lw        a1, 0(a7)
  016a4:  9c43       c.lw      a5, 0(a5)
  016a6:  1255       c.lwsp    a0, 0x24(sp)
  016a8:  9d8d       c.sub     a1, a5
  016aa:  ef103055   jal       0x33fc                          ; -> _IQ24mpy
  016ae:  aa85       c.mv      a1, a0
  016b0:  2285       c.mv      a0, s0
  016b2:  ef10b054   jal       0x33fc                          ; -> _IQ24mpy
  016b6:  d685       c.mv      a1, s5
  016b8:  2695       c.add     a0, s1
  016ba:  ef10d043   jal       0x32f6                          ; -> _IQ24div
  016be:  83a70c00   lw        a5, 0(s9)
  016c2:  e255       c.lwsp    a1, 0x38(sp)
  016c4:  3304f500   add       s0, a0, a5
  016c8:  37a51900   lui       a0, 0x19a                       ; 0x0019A000
  016cc:  1305a599   addi      a0, a0, -0x666                  ; = 0x0019999A
  016d0:  ef10d052   jal       0x33fc                          ; -> _IQ24mpy
  016d4:  aa84       c.mv      s1, a0
  016d6:  3765e600   lui       a0, 0xe66                       ; 0x00E66000
  016da:  a285       c.mv      a1, s0
  016dc:  13056566   addi      a0, a0, 0x666                   ; = 0x00E66666
  016e0:  ef10d051   jal       0x33fc                          ; -> _IQ24mpy
  016e4:  aa94       c.add     s1, a0
  016e6:  23a09c00   sw        s1, 0(s9)
  016ea:  b7370020   lui       a5, 0x20003                     ; 0x20003000 SRAM
  016ee:  210b       c.addi    s6, 8                           ; = 0x20002ED8 SRAM+0x2ED8
  016f0:  93870733   addi      a5, a5, 0x330                   ; = 0x20003330 SRAM+0x3330
  016f4:  a10c       c.addi    s9, 8
  016f6:  e318fbce   bne       s6,a5, 0x13e6                   ; -> 0x13e6
  016fa:  d247       c.lwsp    a5, 0x14(sp)
  016fc:  054c       c.li      s8, 1
  016fe:  9107       c.addi    a5, 4
  01700:  3eca       c.swsp    a5, 0x14(sp)
  01702:  b257       c.lwsp    a5, 0x2c(sp)
  01704:  3ec8       c.swsp    a5, 0x10(sp)
  01706:  b7270020   lui       a5, 0x20002                     ; 0x20002000 SRAM
  0170a:  938b070e   addi      s7, a5, 0xe0                    ; = 0x200020E0 SRAM+0x20E0
  0170e:  b7170020   lui       a5, 0x20001                     ; 0x20001000 SRAM
  01712:  138d0775   addi      s10, a5, 0x750                  ; = 0x20001750 SRAM+0x1750
  01716:  c247       c.lwsp    a5, 0x10(sp)
  01718:  6395b701   bne       a5,s11, 0x1722                  ; -> 0x1722
  0171c:  2561       c.addi16sp sp, 0x60
  0171e:  6fe03fa2   j         0x140                           ; -> 0x140
  01722:  d257       c.lwsp    a5, 0x34(sp)
  01724:  62d6       c.swsp    s8, 0x2c(sp)
  01726:  3ed4       c.swsp    a5, 0x28(sp)
  01728:  6db1       c.j       0x13d2                          ; -> 0x13d2
  0172a:  93c7faff   not       a5, s5
  0172e:  fd87       c.srai    a5, 0x1f
  01730:  b3fafa00   and       s5, s5, a5
  01734:  39bb       c.j       0x1452                          ; -> 0x1452
  01736:  9347faff   not       a5, s4
  0173a:  fd87       c.srai    a5, 0x1f
  0173c:  337afa00   and       s4, s4, a5
  01740:  2db3       c.j       0x146a                          ; -> 0x146a

flip_render:
  01742:  efe27f9d   jal       t0, 0x118                       ; -> __riscv_save_4
  01746:  8544       c.li      s1, 1
  01748:  138ac1a7   addi      s4, gp, -0x584                  ; = 0x200002FC SRAM+0x2FC
  0174c:  c54a       c.li      s5, 0x11
  0174e:  1384f4ff   addi      s0, s1, -1
  01752:  1389f40e   addi      s2, s1, 0xef
  01756:  4204       c.slli    s0, 0x10
  01758:  4209       c.slli    s2, 0x10
  0175a:  b3894401   add       s3, s1, s4
  0175e:  4180       c.srli    s0, 0x10
  01760:  13590901   srli      s2, s2, 0x10
  01764:  83c72901   lbu       a5, 0x12(s3)
  01768:  8545       c.li      a1, 1
  0176a:  93f7d70f   andi      a5, a5, 0xfd
  0176e:  91c3       c.beqz    a5, 0x1772                      ; -> 0x1772
  01770:  8145       c.li      a1, 0
  01772:  2285       c.mv      a0, s0
  01774:  4104       c.addi    s0, 0x10
  01776:  4204       c.slli    s0, 0x10
  01778:  4180       c.srli    s0, 0x10
  0177a:  3122       c.jal     0x1886                          ; -> led_set_pixel
  0177c:  c909       c.addi    s3, 0x12
  0177e:  e31324ff   bne       s0,s2, 0x1764                   ; -> 0x1764
  01782:  8504       c.addi    s1, 1
  01784:  e39554fd   bne       s1,s5, 0x174e                   ; -> 0x174e
  01788:  6fe09f9c   j         0x150                           ; -> 0x150

NMI_Handler:
  0178c:  01a0       c.j       0x178c                          ; -> NMI_Handler

HardFault_Handler:
  0178e:  b707efbe   lui       a5, 0xbeef0                     ; 0xBEEF0000
  01792:  37e700e0   lui       a4, 0xe000e                     ; 0xE000E000 PFIC
  01796:  93870708   addi      a5, a5, 0x80                    ; = 0xBEEF0080
  0179a:  3cc7       c.sw      a5, 0x48(a4)                    ; PFIC+0x48
  0179c:  01a0       c.j       0x179c                          ; -> 0x179c

dma_channel_setup:
  0179e:  efe27f99   jal       t0, 0x134                       ; -> __riscv_save_2
  017a2:  7971       c.addi16sp sp, -0x30
  017a4:  2a84       c.mv      s0, a0
  017a6:  ae84       c.mv      s1, a1
  017a8:  3289       c.mv      s2, a2
  017aa:  8145       c.li      a1, 0
  017ac:  1306c002   addi      a2, zero, 0x2c
  017b0:  4800       c.addi4spn a0, sp, 4
  017b2:  efe07f9b   jal       0x168                           ; -> memset
  017b6:  2285       c.mv      a0, s0
  017b8:  ef10a03d   jal       0x2b92                          ; -> DMA_DeInit
  017bc:  c147       c.li      a5, 0x10
  017be:  3ec6       c.swsp    a5, 0xc(sp)
  017c0:  3ec8       c.swsp    a5, 0x10(sp)
  017c2:  93070008   addi      a5, zero, 0x80
  017c6:  3ecc       c.swsp    a5, 0x18(sp)
  017c8:  93070020   addi      a5, zero, 0x200
  017cc:  3ece       c.swsp    a5, 0x1c(sp)
  017ce:  8567       c.lui     a5, 1                           ; 0x00001000
  017d0:  93870780   addi      a5, a5, -0x800                  ; = 0x00000800
  017d4:  3ed0       c.swsp    a5, 0x20(sp)
  017d6:  93070002   addi      a5, zero, 0x20
  017da:  3ed2       c.swsp    a5, 0x24(sp)
  017dc:  4c00       c.addi4spn a1, sp, 4
  017de:  8967       c.lui     a5, 2                           ; 0x00002000
  017e0:  2285       c.mv      a0, s0
  017e2:  26c2       c.swsp    s1, 4(sp)
  017e4:  4ac4       c.swsp    s2, 8(sp)
  017e6:  3ed4       c.swsp    a5, 0x28(sp)
  017e8:  02ca       c.swsp    zero, 0x14(sp)
  017ea:  02d6       c.swsp    zero, 0x2c(sp)
  017ec:  ef10c045   jal       0x2c48                          ; -> DMA_Init
  017f0:  4561       c.addi16sp sp, 0x30
  017f2:  6fe0bf96   j         0x15c                           ; -> 0x15c

matrix_dma_disable:
  017f6:  efe2ff93   jal       t0, 0x134                       ; -> __riscv_save_2
  017fa:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  017fe:  8145       c.li      a1, 0
  01800:  13058505   addi      a0, a0, 0x58                    ; = 0x40020058 DMA1+0x58
  01804:  ef10c047   jal       0x2c80                          ; -> DMA_Cmd
  01808:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  0180c:  8145       c.li      a1, 0
  0180e:  7105       c.addi    a0, 0x1c                        ; = 0x4002001C DMA1+0x1C
  01810:  ef100047   jal       0x2c80                          ; -> DMA_Cmd
  01814:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01818:  8145       c.li      a1, 0
  0181a:  13054504   addi      a0, a0, 0x44                    ; = 0x40020044 DMA1+0x44
  0181e:  ef102046   jal       0x2c80                          ; -> DMA_Cmd
  01822:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01826:  8145       c.li      a1, 0
  01828:  13050503   addi      a0, a0, 0x30                    ; = 0x40020030 DMA1+0x30
  0182c:  ef104045   jal       0x2c80                          ; -> DMA_Cmd
  01830:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01834:  8145       c.li      a1, 0
  01836:  1305c506   addi      a0, a0, 0x6c                    ; = 0x4002006C DMA1+0x6C
  0183a:  ef106044   jal       0x2c80                          ; -> DMA_Cmd
  0183e:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01842:  c145       c.li      a1, 0x10
  01844:  13058505   addi      a0, a0, 0x58                    ; = 0x40020058 DMA1+0x58
  01848:  ef10c044   jal       0x2c94                          ; -> DMA_ClearFlag?
  0184c:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01850:  c145       c.li      a1, 0x10
  01852:  7105       c.addi    a0, 0x1c                        ; = 0x4002001C DMA1+0x1C
  01854:  ef100044   jal       0x2c94                          ; -> DMA_ClearFlag?
  01858:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  0185c:  c145       c.li      a1, 0x10
  0185e:  13054504   addi      a0, a0, 0x44                    ; = 0x40020044 DMA1+0x44
  01862:  ef102043   jal       0x2c94                          ; -> DMA_ClearFlag?
  01866:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  0186a:  c145       c.li      a1, 0x10
  0186c:  13050503   addi      a0, a0, 0x30                    ; = 0x40020030 DMA1+0x30
  01870:  ef104042   jal       0x2c94                          ; -> DMA_ClearFlag?
  01874:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01878:  c145       c.li      a1, 0x10
  0187a:  1305c506   addi      a0, a0, 0x6c                    ; = 0x4002006C DMA1+0x6C
  0187e:  ef106041   jal       0x2c94                          ; -> DMA_ClearFlag?
  01882:  6fe0bf8d   j         0x15c                           ; -> 0x15c

led_set_pixel:
  01886:  9167       c.lui     a5, 4                           ; 0x00004000
  01888:  0605       c.slli    a0, 1
  0188a:  93870747   addi      a5, a5, 0x470                   ; = 0x00004470
  0188e:  aa97       c.add     a5, a0
  01890:  9623       xw.c.lhu  a3, 0x0(a5)
  01892:  3d47       c.li      a4, 0xf
  01894:  0545       c.li      a0, 1
  01896:  b3f7e602   remu      a5, a3, a4
  0189a:  b3d6e602   divu      a3, a3, a4
  0189e:  33b7d700   sltu      a4, a5, a3
  018a2:  13371700   seqz      a4, a4
  018a6:  ba97       c.add     a5, a4
  018a8:  13962600   slli      a2, a3, 2
  018ac:  1d47       c.li      a4, 7
  018ae:  639aa508   bne       a1,a0, 0x1942                   ; -> 0x1942
  018b2:  6372f708   bgeu      a4,a5, 0x1936                   ; -> 0x1936
  018b6:  37070020   lui       a4, 0x20000                     ; 0x20000000 g_cfg_hi
  018ba:  13070700   mv        a4, a4
  018be:  3297       c.add     a4, a2
  018c0:  e117       c.addi    a5, -8
  018c2:  8d45       c.li      a1, 3
  018c4:  8a07       c.slli    a5, 2
  018c6:  b397f500   sll       a5, a1, a5
  018ca:  0c43       c.lw      a1, 0(a4)
  018cc:  cd8f       c.or      a5, a1
  018ce:  1cc3       c.sw      a5, 0(a4)
  018d0:  83c74185   lbu       a5, -0x7ac(gp)                  ; g_led_nocomp
  018d4:  a5e3       c.bnez    a5, 0x1934                      ; -> 0x1934
  018d6:  37070020   lui       a4, 0x20000                     ; 0x20000000 g_cfg_hi
  018da:  13070700   mv        a4, a4
  018de:  3297       c.add     a4, a2
  018e0:  03280700   lw        a6, 0(a4)
  018e4:  37070020   lui       a4, 0x20000                     ; 0x20000000 g_cfg_hi
  018e8:  13070704   addi      a4, a4, 0x40                    ; = 0x20000040 g_cfg_lo
  018ec:  3297       c.add     a4, a2
  018ee:  0843       c.lw      a0, 0(a4)
  018f0:  2146       c.li      a2, 8
  018f2:  0d47       c.li      a4, 3
  018f4:  b375e800   and       a1, a6, a4
  018f8:  b335b000   snez      a1, a1
  018fc:  ae97       c.add     a5, a1
  018fe:  b375e500   and       a1, a0, a4
  01902:  b335b000   snez      a1, a1
  01906:  7d16       c.addi    a2, -1
  01908:  ae97       c.add     a5, a1
  0190a:  1207       c.slli    a4, 4
  0190c:  65f6       c.bnez    a2, 0x18f4                      ; -> 0x18f4
  0190e:  fd17       c.addi    a5, -1
  01910:  13078025   addi      a4, zero, 0x258
  01914:  93f7f70f   andi      a5, a5, 0xff
  01918:  b307f740   sub       a5, a4, a5
  0191c:  c207       c.slli    a5, 0x10
  0191e:  c183       c.srli    a5, 0x10
  01920:  37370020   lui       a4, 0x20003                     ; 0x20003000 SRAM
  01924:  13d68700   srli      a2, a5, 8
  01928:  8606       c.slli    a3, 1
  0192a:  1307073b   addi      a4, a4, 0x3b0                   ; = 0x200033B0 SRAM+0x33B0
  0192e:  ba96       c.add     a3, a4
  01930:  918f       c.sub     a5, a2
  01932:  9ea2       xw.c.sh   a5, 0x0(a3)
  01934:  8280       c.jr      ra
  01936:  37070020   lui       a4, 0x20000                     ; 0x20000000 g_cfg_hi
  0193a:  13070704   addi      a4, a4, 0x40                    ; = 0x20000040 g_cfg_lo
  0193e:  3297       c.add     a4, a2
  01940:  49b7       c.j       0x18c2                          ; -> 0x18c2
  01942:  6372f702   bgeu      a4,a5, 0x1966                   ; -> 0x1966
  01946:  b7050020   lui       a1, 0x20000                     ; 0x20000000 g_cfg_hi
  0194a:  93850500   mv        a1, a1
  0194e:  b295       c.add     a1, a2
  01950:  e117       c.addi    a5, -8
  01952:  3d47       c.li      a4, 0xf
  01954:  8a07       c.slli    a5, 2
  01956:  b317f700   sll       a5, a4, a5
  0195a:  9841       c.lw      a4, 0(a1)
  0195c:  93c7f7ff   not       a5, a5
  01960:  f98f       c.and     a5, a4
  01962:  9cc1       c.sw      a5, 0(a1)
  01964:  b5b7       c.j       0x18d0                          ; -> 0x18d0
  01966:  b7050020   lui       a1, 0x20000                     ; 0x20000000 g_cfg_hi
  0196a:  93850504   addi      a1, a1, 0x40                    ; = 0x20000040 g_cfg_lo
  0196e:  b295       c.add     a1, a2
  01970:  cdb7       c.j       0x1952                          ; -> 0x1952

matrix_init:
  01972:  efe26ffa   jal       t0, 0x118                       ; -> __riscv_save_4
  01976:  0565       c.lui     a0, 1                           ; 0x00001000
  01978:  5d71       c.addi16sp sp, -0x50
  0197a:  8545       c.li      a1, 1
  0197c:  13058580   addi      a0, a0, -0x7f8                  ; = 0x00000808
  01980:  02cc       c.swsp    zero, 0x18(sp)
  01982:  02ce       c.swsp    zero, 0x1c(sp)
  01984:  02d0       c.swsp    zero, 0x20(sp)
  01986:  02c6       c.swsp    zero, 0xc(sp)
  01988:  02c8       c.swsp    zero, 0x10(sp)
  0198a:  231a0100   sh        zero, 0x14(sp)
  0198e:  ef10807a   jal       0x3136                          ; -> RCC_APB2PeriphClockCmd
  01992:  8545       c.li      a1, 1
  01994:  2e85       c.mv      a0, a1
  01996:  ef108078   jal       0x311e                          ; -> RCC_AHBPeriphClockCmd
  0199a:  fd57       c.li      a5, -1
  0199c:  37150140   lui       a0, 0x40011                     ; 0x40011000 GPIOC
  019a0:  fc84       xw.c.shsp a5, 0x18(sp)
  019a2:  2c08       c.addi4spn a1, sp, 0x18
  019a4:  8d47       c.li      a5, 3
  019a6:  130505c0   addi      a0, a0, -0x400                  ; = 0x40010C00 GPIOB+0x0
  019aa:  b7340020   lui       s1, 0x20003                     ; 0x20003000 SRAM
  019ae:  37340020   lui       s0, 0x20003                     ; 0x20003000 SRAM
  019b2:  3ece       c.swsp    a5, 0x1c(sp)
  019b4:  02d0       c.swsp    zero, 0x20(sp)
  019b6:  93840437   addi      s1, s1, 0x370                   ; = 0x20003370 SRAM+0x3370
  019ba:  ef102046   jal       0x2e1c                          ; -> GPIO_Init
  019be:  1304043b   addi      s0, s0, 0x3b0                   ; = 0x200033B0 SRAM+0x33B0
  019c2:  2287       c.mv      a4, s0
  019c4:  a686       c.mv      a3, s1
  019c6:  8147       c.li      a5, 0
  019c8:  0548       c.li      a6, 1
  019ca:  93058025   addi      a1, zero, 0x258
  019ce:  4146       c.li      a2, 0x10
  019d0:  3315f800   sll       a0, a6, a5
  019d4:  88c2       c.sw      a0, 0(a3)
  019d6:  0ea3       xw.c.sh   a1, 0x0(a4)
  019d8:  8507       c.addi    a5, 1
  019da:  9106       c.addi    a3, 4
  019dc:  0907       c.addi    a4, 2
  019de:  e399c7fe   bne       a5,a2, 0x19d0                   ; -> 0x19d0
  019e2:  b7390020   lui       s3, 0x20003                     ; 0x20003000 SRAM
  019e6:  13060004   addi      a2, zero, 0x40
  019ea:  9305f00f   addi      a1, zero, 0xff
  019ee:  13850933   addi      a0, s3, 0x330                   ; = 0x20003330 SRAM+0x3330
  019f2:  efe06ff7   jal       0x168                           ; -> memset
  019f6:  0149       c.li      s2, 0
  019f8:  130a000f   addi      s4, zero, 0xf0
  019fc:  13150901   slli      a0, s2, 0x10
  01a00:  8145       c.li      a1, 0
  01a02:  4181       c.srli    a0, 0x10
  01a04:  0509       c.addi    s2, 1
  01a06:  4135       c.jal     0x1886                          ; -> led_set_pixel
  01a08:  e31a49ff   bne       s2,s4, 0x19fc                   ; -> 0x19fc
  01a0c:  b7150140   lui       a1, 0x40011                     ; 0x40011000 GPIOC
  01a10:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01a14:  2686       c.mv      a2, s1
  01a16:  9385c5c0   addi      a1, a1, -0x3f4                  ; = 0x40010C0C GPIOB+0xC
  01a1a:  1305c506   addi      a0, a0, 0x6c                    ; = 0x4002006C DMA1+0x6C
  01a1e:  4133       c.jal     0x179e                          ; -> dma_channel_setup
  01a20:  37060020   lui       a2, 0x20000                     ; 0x20000000 g_cfg_hi
  01a24:  b7150140   lui       a1, 0x40011                     ; 0x40011000 GPIOC
  01a28:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01a2c:  13060604   addi      a2, a2, 0x40                    ; = 0x20000040 g_cfg_lo
  01a30:  938505c0   addi      a1, a1, -0x400                  ; = 0x40010C00 GPIOB+0x0
  01a34:  7105       c.addi    a0, 0x1c                        ; = 0x4002001C DMA1+0x1C
  01a36:  a533       c.jal     0x179e                          ; -> dma_channel_setup
  01a38:  37060020   lui       a2, 0x20000                     ; 0x20000000 g_cfg_hi
  01a3c:  b7150140   lui       a1, 0x40011                     ; 0x40011000 GPIOC
  01a40:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01a44:  13060600   mv        a2, a2
  01a48:  938545c0   addi      a1, a1, -0x3fc                  ; = 0x40010C04 GPIOB+0x4
  01a4c:  13050503   addi      a0, a0, 0x30                    ; = 0x40020030 DMA1+0x30
  01a50:  eff0ffd4   jal       0x179e                          ; -> dma_channel_setup
  01a54:  b7150140   lui       a1, 0x40011                     ; 0x40011000 GPIOC
  01a58:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01a5c:  13860933   addi      a2, s3, 0x330                   ; = 0x20003330 SRAM+0x3330
  01a60:  938505c1   addi      a1, a1, -0x3f0                  ; = 0x40010C10 GPIOB+0x10
  01a64:  13058505   addi      a0, a0, 0x58                    ; = 0x40020058 DMA1+0x58
  01a68:  eff07fd3   jal       0x179e                          ; -> dma_channel_setup
  01a6c:  1306c002   addi      a2, zero, 0x2c
  01a70:  8145       c.li      a1, 0
  01a72:  4810       c.addi4spn a0, sp, 0x24
  01a74:  efe04fef   jal       0x168                           ; -> memset
  01a78:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01a7c:  13054504   addi      a0, a0, 0x44                    ; = 0x40020044 DMA1+0x44
  01a80:  ef102011   jal       0x2b92                          ; -> DMA_DeInit
  01a84:  b7370140   lui       a5, 0x40013                     ; 0x40013000 SPI1
  01a88:  9387c7c3   addi      a5, a5, -0x3c4                  ; = 0x40012C3C TIM1+0x3C
  01a8c:  3ed2       c.swsp    a5, 0x24(sp)
  01a8e:  c147       c.li      a5, 0x10
  01a90:  3ed6       c.swsp    a5, 0x2c(sp)
  01a92:  3ed8       c.swsp    a5, 0x30(sp)
  01a94:  93070008   addi      a5, zero, 0x80
  01a98:  3edc       c.swsp    a5, 0x38(sp)
  01a9a:  93070010   addi      a5, zero, 0x100
  01a9e:  3ede       c.swsp    a5, 0x3c(sp)
  01aa0:  93070040   addi      a5, zero, 0x400
  01aa4:  bec0       c.swsp    a5, 0x40(sp)
  01aa6:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01aaa:  93070002   addi      a5, zero, 0x20
  01aae:  bec2       c.swsp    a5, 0x44(sp)
  01ab0:  4c10       c.addi4spn a1, sp, 0x24
  01ab2:  8967       c.lui     a5, 2                           ; 0x00002000
  01ab4:  13054504   addi      a0, a0, 0x44                    ; = 0x40020044 DMA1+0x44
  01ab8:  22d4       c.swsp    s0, 0x28(sp)
  01aba:  bec4       c.swsp    a5, 0x48(sp)
  01abc:  02da       c.swsp    zero, 0x34(sp)
  01abe:  82c6       c.swsp    zero, 0x4c(sp)
  01ac0:  ef108018   jal       0x2c48                          ; -> DMA_Init
  01ac4:  d147       c.li      a5, 0x14
  01ac6:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01aca:  3ec6       c.swsp    a5, 0xc(sp)
  01acc:  6c00       c.addi4spn a1, sp, 0xc
  01ace:  93077025   addi      a5, zero, 0x257
  01ad2:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01ad6:  3ec8       c.swsp    a5, 0x10(sp)
  01ad8:  230a0100   sb        zero, 0x14(sp)
  01adc:  ef10006c   jal       0x319c                          ; -> TIM_TimeBaseInit
  01ae0:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01ae4:  8545       c.li      a1, 1
  01ae6:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01aea:  ef10a074   jal       0x3234                          ; -> TIM_SetCompare1
  01aee:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01af2:  8545       c.li      a1, 1
  01af4:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01af8:  ef100074   jal       0x3238                          ; -> TIM_SetCompare2
  01afc:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01b00:  93058025   addi      a1, zero, 0x258
  01b04:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01b08:  ef104073   jal       0x323c                          ; -> TIM_SetCompare3
  01b0c:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01b10:  8545       c.li      a1, 1
  01b12:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01b16:  ef10a072   jal       0x3240                          ; -> TIM_SetCompare4
  01b1a:  8965       c.lui     a1, 2                           ; 0x00002000
  01b1c:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01b20:  0546       c.li      a2, 1
  01b22:  938505f0   addi      a1, a1, -0x100                  ; = 0x00001F00
  01b26:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01b2a:  ef102070   jal       0x322c                          ; -> TIM_DMACmd
  01b2e:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01b32:  0546       c.li      a2, 1
  01b34:  ad45       c.li      a1, 0xb
  01b36:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01b3a:  ef10006e   jal       0x321a                          ; -> TIM_ITConfig
  01b3e:  8567       c.lui     a5, 1                           ; 0x00001000
  01b40:  37e700e0   lui       a4, 0xe000e                     ; 0xE000E000 PFIC
  01b44:  93870780   addi      a5, a5, -0x800                  ; = 0x00000800
  01b48:  2322f710   sw        a5, 0x104(a4)                   ; PFIC+0x104
  01b4c:  93070020   addi      a5, zero, 0x200
  01b50:  2322f710   sw        a5, 0x104(a4)                   ; PFIC+0x104
  01b54:  6161       c.addi16sp sp, 0x50
  01b56:  6fe0afdf   j         0x150                           ; -> 0x150

matrix_start:
  01b5a:  efe2afdd   jal       t0, 0x134                       ; -> __riscv_save_2
  01b5e:  eff09fc9   jal       0x17f6                          ; -> matrix_dma_disable
  01b62:  8965       c.lui     a1, 2                           ; 0x00002000
  01b64:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01b68:  0546       c.li      a2, 1
  01b6a:  938505f0   addi      a1, a1, -0x100                  ; = 0x00001F00
  01b6e:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01b72:  ef10a06b   jal       0x322c                          ; -> TIM_DMACmd
  01b76:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01b7a:  0546       c.li      a2, 1
  01b7c:  ad45       c.li      a1, 0xb
  01b7e:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01b82:  ef108069   jal       0x321a                          ; -> TIM_ITConfig
  01b86:  8567       c.lui     a5, 1                           ; 0x00001000
  01b88:  37e700e0   lui       a4, 0xe000e                     ; 0xE000E000 PFIC
  01b8c:  93870780   addi      a5, a5, -0x800                  ; = 0x00000800
  01b90:  2322f710   sw        a5, 0x104(a4)                   ; PFIC+0x104
  01b94:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01b98:  93070020   addi      a5, zero, 0x200
  01b9c:  2322f710   sw        a5, 0x104(a4)                   ; PFIC+0x104
  01ba0:  8545       c.li      a1, 1
  01ba2:  13058505   addi      a0, a0, 0x58                    ; = 0x40020058 DMA1+0x58
  01ba6:  ef10a00d   jal       0x2c80                          ; -> DMA_Cmd
  01baa:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01bae:  8545       c.li      a1, 1
  01bb0:  7105       c.addi    a0, 0x1c                        ; = 0x4002001C DMA1+0x1C
  01bb2:  ef10e00c   jal       0x2c80                          ; -> DMA_Cmd
  01bb6:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01bba:  8545       c.li      a1, 1
  01bbc:  13054504   addi      a0, a0, 0x44                    ; = 0x40020044 DMA1+0x44
  01bc0:  ef10000c   jal       0x2c80                          ; -> DMA_Cmd
  01bc4:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01bc8:  8545       c.li      a1, 1
  01bca:  13050503   addi      a0, a0, 0x30                    ; = 0x40020030 DMA1+0x30
  01bce:  ef10200b   jal       0x2c80                          ; -> DMA_Cmd
  01bd2:  37050240   lui       a0, 0x40020                     ; 0x40020000 DMA1
  01bd6:  8545       c.li      a1, 1
  01bd8:  1305c506   addi      a0, a0, 0x6c                    ; = 0x4002006C DMA1+0x6C
  01bdc:  ef10400a   jal       0x2c80                          ; -> DMA_Cmd
  01be0:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01be4:  8145       c.li      a1, 0
  01be6:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01bea:  ef106064   jal       0x3230                          ; -> TIM_SetCounter
  01bee:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01bf2:  8545       c.li      a1, 1
  01bf4:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01bf8:  ef10e060   jal       0x3206                          ; -> TIM_Cmd
  01bfc:  6fe00fd6   j         0x15c                           ; -> 0x15c

matrix_off:
  01c00:  efe24fd3   jal       t0, 0x134                       ; -> __riscv_save_2
  01c04:  8965       c.lui     a1, 2                           ; 0x00002000
  01c06:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01c0a:  0146       c.li      a2, 0
  01c0c:  938505f0   addi      a1, a1, -0x100                  ; = 0x00001F00
  01c10:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01c14:  ef108061   jal       0x322c                          ; -> TIM_DMACmd
  01c18:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01c1c:  0146       c.li      a2, 0
  01c1e:  ad45       c.li      a1, 0xb
  01c20:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01c24:  ef10605f   jal       0x321a                          ; -> TIM_ITConfig
  01c28:  8567       c.lui     a5, 1                           ; 0x00001000
  01c2a:  37e700e0   lui       a4, 0xe000e                     ; 0xE000E000 PFIC
  01c2e:  93870780   addi      a5, a5, -0x800                  ; = 0x00000800
  01c32:  2322f718   sw        a5, 0x184(a4)                   ; PFIC+0x184
  01c36:  0f100000   fence.i   
  01c3a:  93070020   addi      a5, zero, 0x200
  01c3e:  2322f718   sw        a5, 0x184(a4)                   ; PFIC+0x184
  01c42:  0f100000   fence.i   
  01c46:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01c4a:  8145       c.li      a1, 0
  01c4c:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01c50:  ef10605b   jal       0x3206                          ; -> TIM_Cmd
  01c54:  eff03fba   jal       0x17f6                          ; -> matrix_dma_disable
  01c58:  b7170140   lui       a5, 0x40011                     ; 0x40011000 GPIOC
  01c5c:  938707c0   addi      a5, a5, -0x400                  ; = 0x40010C00 GPIOB+0x0
  01c60:  7d57       c.li      a4, -1
  01c62:  d8cb       c.sw      a4, 0x14(a5)                    ; GPIOB+0x14
  01c64:  23a00700   sw        zero, 0(a5)                     ; GPIOB+0x0
  01c68:  23a20700   sw        zero, 4(a5)                     ; GPIOB+0x4
  01c6c:  6fe00fcf   j         0x15c                           ; -> 0x15c

TIM1_UP_IRQHandler:
  01c70:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01c74:  8545       c.li      a1, 1
  01c76:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01c7a:  ef10005e   jal       0x325a                          ; -> TIM_ClearITPendingBit
  01c7e:  73002030   mret      

TIM1_CC_IRQHandler:
  01c82:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  01c86:  e945       c.li      a1, 0x1a
  01c88:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  01c8c:  ef10e05c   jal       0x325a                          ; -> TIM_ClearITPendingBit
  01c90:  73002030   mret      

activity_reset:
  01c94:  03a7818a   lw        a4, -0x758(gp)                  ; g_millis
  01c98:  23a6e188   sw        a4, -0x774(gp)                  ; g_last_activity_ms
  01c9c:  03a7418a   lw        a4, -0x75c(gp)                  ; g_last_gx
  01ca0:  23aee188   sw        a4, -0x764(gp)                  ; g_ref_gx
  01ca4:  03a7018a   lw        a4, -0x760(gp)                  ; g_last_gy
  01ca8:  23ace188   sw        a4, -0x768(gp)                  ; g_ref_gy
  01cac:  23a80188   sw        zero, -0x770(gp)                ; g_idle_ms
  01cb0:  23aa0188   sw        zero, -0x76c(gp)                ; g_moving_ms
  01cb4:  23a6018a   sw        zero, -0x754(gp)                ; g_idle_ms_copy
  01cb8:  8280       c.jr      ra

load_mode:
  01cba:  b7070108   lui       a5, 0x8010                      ; 0x08010000
  01cbe:  03a547c0   lw        a0, -0x3fc(a5)
  01cc2:  83a707c0   lw        a5, -0x400(a5)
  01cc6:  37b7b3b9   lui       a4, 0xb9b3b                     ; 0xB9B3B000
  01cca:  1307076b   addi      a4, a4, 0x6b0                   ; = 0xB9B3B6B0
  01cce:  ba97       c.add     a5, a4
  01cd0:  81ef       c.bnez    a5, 0x1ce8                      ; -> 0x1ce8
  01cd2:  93373500   sltiu     a5, a0, 3
  01cd6:  89cb       c.beqz    a5, 0x1ce8                      ; -> 0x1ce8
  01cd8:  37070108   lui       a4, 0x8010                      ; 0x08010000
  01cdc:  032787c0   lw        a4, -0x3f8(a4)
  01ce0:  9347f5ff   not       a5, a0
  01ce4:  6383e700   beq       a5,a4, 0x1cea                   ; -> 0x1cea
  01ce8:  0545       c.li      a0, 1
  01cea:  8280       c.jr      ra

heart_particles_init:
  01cec:  efe24fc1   jal       t0, 0x100                       ; -> __riscv_save_12
  01cf0:  83ad0181   lw        s11, -0x7f0(gp)                 ; g_f_0_5
  01cf4:  9169       c.lui     s3, 4                           ; 0x00004000
  01cf6:  bd44       c.li      s1, 0xf
  01cf8:  373a0020   lui       s4, 0x20003                     ; 0x20003000 SRAM
  01cfc:  23940186   sh        zero, -0x798(gp)                ; g_fx_count
  01d00:  9389c97a   addi      s3, s3, 0x7ac                   ; = 0x000047AC
  01d04:  8147       c.li      a5, 0
  01d06:  0144       c.li      s0, 0
  01d08:  130c7007   addi      s8, zero, 0x77
  01d0c:  130a0a3d   addi      s4, s4, 0x3d0                   ; = 0x200033D0 SRAM+0x33D0
  01d10:  d14c       c.li      s9, 0x14
  01d12:  268b       c.mv      s6, s1
  01d14:  930bf00f   addi      s7, zero, 0xff
  01d18:  0149       c.li      s2, 0
  01d1a:  33872901   add       a4, s3, s2
  01d1e:  1823       xw.c.lbu  a4, 0x0(a4)
  01d20:  39c3       c.beqz    a4, 0x1d66                      ; -> 0x1d66
  01d22:  63628c04   bltu      s8,s0, 0x1d66                   ; -> 0x1d66
  01d26:  130d1400   addi      s10, s0, 1
  01d2a:  33049403   mul       s0, s0, s9
  01d2e:  1375f90f   andi      a0, s2, 0xff
  01d32:  5294       c.add     s0, s4
  01d34:  08a8       xw.c.sb   a0, 0x10(s0)
  01d36:  04b8       xw.c.sb   s1, 0x11(s0)
  01d38:  ef20402a   jal       0x3fdc                          ; -> __floatunsisf
  01d3c:  ee85       c.mv      a1, s11
  01d3e:  ef103002   jal       0x3560                          ; -> __addsf3
  01d42:  08c0       c.sw      a0, 0(s0)
  01d44:  2685       c.mv      a0, s1
  01d46:  ef206029   jal       0x3fdc                          ; -> __floatunsisf
  01d4a:  ee85       c.mv      a1, s11
  01d4c:  ef105001   jal       0x3560                          ; -> __addsf3
  01d50:  93070000   mv        a5, zero
  01d54:  1cc4       c.sw      a5, 8(s0)
  01d56:  5cc4       c.sw      a5, 0xc(s0)
  01d58:  48c0       c.sw      a0, 4(s0)
  01d5a:  23090400   sb        zero, 0x12(s0)
  01d5e:  13140d01   slli      s0, s10, 0x10
  01d62:  4180       c.srli    s0, 0x10
  01d64:  8547       c.li      a5, 1
  01d66:  0509       c.addi    s2, 1
  01d68:  e31969fb   bne       s2,s6, 0x1d1a                   ; -> 0x1d1a
  01d6c:  fd14       c.addi    s1, -1
  01d6e:  93f4f40f   andi      s1, s1, 0xff
  01d72:  bd09       c.addi    s3, 0xf                         ; = 0x000047BB
  01d74:  e39274fb   bne       s1,s7, 0x1d18                   ; -> 0x1d18
  01d78:  99c3       c.beqz    a5, 0x1d7e                      ; -> 0x1d7e
  01d7a:  23948186   sh        s0, -0x798(gp)                  ; g_fx_count
  01d7e:  23800186   sb        zero, -0x7a0(gp)                ; g_fx_state
  01d82:  23a20186   sw        zero, -0x79c(gp)                ; g_heart_frame
  01d86:  23a40188   sw        zero, -0x778(gp)                ; g_fx_timer
  01d8a:  2937       c.jal     0x1c94                          ; -> activity_reset
  01d8c:  6fe04fbb   j         0x140                           ; -> 0x140

led_clear_all2:
  01d90:  efe24fba   jal       t0, 0x134                       ; -> __riscv_save_2
  01d94:  4111       c.addi    sp, -0x10
  01d96:  0145       c.li      a0, 0
  01d98:  1304000f   addi      s0, zero, 0xf0
  01d9c:  8145       c.li      a1, 0
  01d9e:  2ac6       c.swsp    a0, 0xc(sp)
  01da0:  eff07fae   jal       0x1886                          ; -> led_set_pixel
  01da4:  3245       c.lwsp    a0, 0xc(sp)
  01da6:  0505       c.addi    a0, 1
  01da8:  4205       c.slli    a0, 0x10
  01daa:  4181       c.srli    a0, 0x10
  01dac:  e31885fe   bne       a0,s0, 0x1d9c                   ; -> 0x1d9c
  01db0:  4101       c.addi    sp, 0x10
  01db2:  6fe0afba   j         0x15c                           ; -> 0x15c

heart_render_particles:
  01db6:  efe22fb6   jal       t0, 0x118                       ; -> __riscv_save_4
  01dba:  d93f       c.jal     0x1d90                          ; -> led_clear_all2
  01dbc:  83a90181   lw        s3, -0x7f0(gp)                  ; g_f_0_5
  01dc0:  b7340020   lui       s1, 0x20003                     ; 0x20003000 SRAM
  01dc4:  0149       c.li      s2, 0
  01dc6:  9384043d   addi      s1, s1, 0x3d0                   ; = 0x200033D0 SRAM+0x33D0
  01dca:  83d78186   lhu       a5, -0x798(gp)                  ; g_fx_count
  01dce:  6366f900   bltu      s2,a5, 0x1dda                   ; -> 0x1dda
  01dd2:  eff09fd8   jal       0x1b5a                          ; -> matrix_start
  01dd6:  6fe0afb7   j         0x150                           ; -> 0x150
  01dda:  d147       c.li      a5, 0x14
  01ddc:  b307f902   mul       a5, s2, a5
  01de0:  ce85       c.mv      a1, s3
  01de2:  a697       c.add     a5, s1
  01de4:  8843       c.lw      a0, 0(a5)
  01de6:  ef10a077   jal       0x3560                          ; -> __addsf3
  01dea:  ef20c00d   jal       0x3ec6                          ; -> __fixsfsi
  01dee:  b947       c.li      a5, 0xe
  01df0:  63c6a700   blt       a5,a0, 0x1dfc                   ; -> 0x1dfc
  01df4:  9347f5ff   not       a5, a0
  01df8:  fd87       c.srai    a5, 0x1f
  01dfa:  e98f       c.and     a5, a0
  01dfc:  13944700   slli      s0, a5, 4
  01e00:  d147       c.li      a5, 0x14
  01e02:  b307f902   mul       a5, s2, a5
  01e06:  ce85       c.mv      a1, s3
  01e08:  a697       c.add     a5, s1
  01e0a:  c843       c.lw      a0, 4(a5)
  01e0c:  ef104075   jal       0x3560                          ; -> __addsf3
  01e10:  ef20600b   jal       0x3ec6                          ; -> __fixsfsi
  01e14:  bd47       c.li      a5, 0xf
  01e16:  63c6a700   blt       a5,a0, 0x1e22                   ; -> 0x1e22
  01e1a:  9347f5ff   not       a5, a0
  01e1e:  fd87       c.srai    a5, 0x1f
  01e20:  e98f       c.and     a5, a0
  01e22:  a297       c.add     a5, s0
  01e24:  13950701   slli      a0, a5, 0x10
  01e28:  0509       c.addi    s2, 1
  01e2a:  8545       c.li      a1, 1
  01e2c:  4181       c.srli    a0, 0x10
  01e2e:  4209       c.slli    s2, 0x10
  01e30:  eff07fa5   jal       0x1886                          ; -> led_set_pixel
  01e34:  13590901   srli      s2, s2, 0x10
  01e38:  49bf       c.j       0x1dca                          ; -> 0x1dca

next_mode:
  01e3a:  efe2afaf   jal       t0, 0x134                       ; -> __riscv_save_2
  01e3e:  83c7a186   lbu       a5, -0x796(gp)                  ; g_matrix_reinit
  01e42:  99c7       c.beqz    a5, 0x1e50                      ; -> 0x1e50
  01e44:  23850186   sb        zero, -0x796(gp)                ; g_matrix_reinit
  01e48:  eff0bfb2   jal       0x1972                          ; -> matrix_init
  01e4c:  eff0ffd0   jal       0x1b5a                          ; -> matrix_start
  01e50:  37040020   lui       s0, 0x20000                     ; 0x20000000 g_cfg_hi
  01e54:  03274408   lw        a4, 0x84(s0)                    ; g_mode
  01e58:  8547       c.li      a5, 1
  01e5a:  5de7       c.bnez    a4, 0x1f08                      ; -> 0x1f08
  01e5c:  2322f408   sw        a5, 0x84(s0)                    ; g_mode
  01e60:  23850186   sb        zero, -0x796(gp)                ; g_matrix_reinit
  01e64:  efe06ffe   jal       0x64a                           ; -> flip_init
  01e68:  23a20188   sw        zero, -0x77c(gp)                ; g_post_shake
  01e6c:  83a7818a   lw        a5, -0x758(gp)                  ; g_millis
  01e70:  9387c75d   addi      a5, a5, 0x5dc
  01e74:  23a0f188   sw        a5, -0x780(gp)                  ; g_shake_lockout_until
  01e78:  23ae0186   sw        zero, -0x784(gp)                ; g_shake_start
  01e7c:  23ac0186   sw        zero, -0x788(gp)                ; g_shake_last
  01e80:  238a0186   sb        zero, -0x78c(gp)                ; g_shake_count
  01e84:  23a80186   sw        zero, -0x790(gp)                ; g_shake_dx
  01e88:  23a60186   sw        zero, -0x794(gp)                ; g_shake_dy
  01e8c:  eff09fe0   jal       0x1c94                          ; -> activity_reset
  01e90:  03244408   lw        s0, 0x84(s0)                    ; g_mode
  01e94:  eff07fe2   jal       0x1cba                          ; -> load_mode
  01e98:  6306a406   beq       s0,a0, 0x1f04                   ; -> 0x1f04
  01e9c:  93078008   addi      a5, zero, 0x88
  01ea0:  73b00780   csrc      2048, a5
  01ea4:  0f100000   fence.i   
  01ea8:  ef00d067   jal       0x2d24                          ; -> FLASH_Unlock
  01eac:  13051003   addi      a0, zero, 0x31
  01eb0:  ef00d069   jal       0x2d4c                          ; -> FLASH_ClearFlag
  01eb4:  37050108   lui       a0, 0x8010                      ; 0x08010000
  01eb8:  130505c0   addi      a0, a0, -0x400                  ; = 0x0800FC00
  01ebc:  ef00306d   jal       0x2d8e                          ; -> FLASH_ErasePage
  01ec0:  9147       c.li      a5, 4
  01ec2:  631bf502   bne       a0,a5, 0x1ef8                   ; -> 0x1ef8
  01ec6:  b7554c46   lui       a1, 0x464c5                     ; 0x464C5000
  01eca:  37050108   lui       a0, 0x8010                      ; 0x08010000
  01ece:  93850595   addi      a1, a1, -0x6b0                  ; = 0x464C4950
  01ed2:  130505c0   addi      a0, a0, -0x400                  ; = 0x0800FC00
  01ed6:  ef00506f   jal       0x2dca                          ; -> FLASH_ProgramWord
  01eda:  37050108   lui       a0, 0x8010                      ; 0x08010000
  01ede:  a285       c.mv      a1, s0
  01ee0:  130545c0   addi      a0, a0, -0x3fc                  ; = 0x0800FC04
  01ee4:  ef00706e   jal       0x2dca                          ; -> FLASH_ProgramWord
  01ee8:  37050108   lui       a0, 0x8010                      ; 0x08010000
  01eec:  9345f4ff   not       a1, s0
  01ef0:  130585c0   addi      a0, a0, -0x3f8                  ; = 0x0800FC08
  01ef4:  ef00706d   jal       0x2dca                          ; -> FLASH_ProgramWord
  01ef8:  ef007064   jal       0x2d3e                          ; -> FLASH_Lock
  01efc:  93078008   addi      a5, zero, 0x88
  01f00:  73a00780   csrs      2048, a5
  01f04:  6fe08fa5   j         0x15c                           ; -> 0x15c
  01f08:  631af700   bne       a4,a5, 0x1f1c                   ; -> 0x1f1c
  01f0c:  8947       c.li      a5, 2
  01f0e:  2322f408   sw        a5, 0x84(s0)
  01f12:  23850186   sb        zero, -0x796(gp)                ; g_matrix_reinit
  01f16:  efe04fed   jal       0x5ea                           ; -> love_start
  01f1a:  b9b7       c.j       0x1e68                          ; -> 0x1e68
  01f1c:  23220408   sw        zero, 0x84(s0)
  01f20:  23850186   sb        zero, -0x796(gp)                ; g_matrix_reinit
  01f24:  eff09fdc   jal       0x1cec                          ; -> heart_particles_init
  01f28:  81b7       c.j       0x1e68                          ; -> 0x1e68

exti_wake_config:
  01f2a:  efe2afa0   jal       t0, 0x134                       ; -> __riscv_save_2
  01f2e:  7971       c.addi16sp sp, -0x30
  01f30:  8545       c.li      a1, 1
  01f32:  1545       c.li      a0, 5
  01f34:  02ca       c.swsp    zero, 0x14(sp)
  01f36:  02cc       c.swsp    zero, 0x18(sp)
  01f38:  02ce       c.swsp    zero, 0x1c(sp)
  01f3a:  02d0       c.swsp    zero, 0x20(sp)
  01f3c:  02d2       c.swsp    zero, 0x24(sp)
  01f3e:  02d4       c.swsp    zero, 0x28(sp)
  01f40:  02d6       c.swsp    zero, 0x2c(sp)
  01f42:  02c6       c.swsp    zero, 0xc(sp)
  01f44:  02c8       c.swsp    zero, 0x10(sp)
  01f46:  ef10001f   jal       0x3136                          ; -> RCC_APB2PeriphClockCmd
  01f4a:  37150140   lui       a0, 0x40011                     ; 0x40011000 GPIOC
  01f4e:  13040008   addi      s0, zero, 0x80
  01f52:  9147       c.li      a5, 4
  01f54:  4c08       c.addi4spn a1, sp, 0x14
  01f56:  13050580   addi      a0, a0, -0x800                  ; = 0x40010800 GPIOA+0x0
  01f5a:  3ece       c.swsp    a5, 0x1c(sp)
  01f5c:  e082       xw.c.shsp s0, 0x14(sp)
  01f5e:  ef00f06b   jal       0x2e1c                          ; -> GPIO_Init
  01f62:  9d45       c.li      a1, 7
  01f64:  0145       c.li      a0, 0
  01f66:  ef10a007   jal       0x2fe0                          ; -> GPIO_EXTILineConfig
  01f6a:  a147       c.li      a5, 8
  01f6c:  8544       c.li      s1, 1
  01f6e:  2285       c.mv      a0, s0
  01f70:  3ed4       c.swsp    a5, 0x28(sp)
  01f72:  22d0       c.swsp    s0, 0x20(sp)
  01f74:  26d6       c.swsp    s1, 0x2c(sp)
  01f76:  02d2       c.swsp    zero, 0x24(sp)
  01f78:  ef00105a   jal       0x2d18                          ; -> EXTI_ClearITPendingBit
  01f7c:  0810       c.addi4spn a0, sp, 0x20
  01f7e:  ef00b051   jal       0x2c98                          ; -> EXTI_Init
  01f82:  93077012   addi      a5, zero, 0x127
  01f86:  7c86       xw.c.shsp a5, 0xc(sp)
  01f88:  6800       c.addi4spn a0, sp, 0xc
  01f8a:  8947       c.li      a5, 2
  01f8c:  5c87       xw.c.sbsp a5, 0xe(sp)
  01f8e:  26c8       c.swsp    s1, 0x10(sp)
  01f90:  ef100009   jal       0x3020                          ; -> NVIC_Init
  01f94:  4561       c.addi16sp sp, 0x30
  01f96:  6fe06f9c   j         0x15c                           ; -> 0x15c

gpio_all_lowpower:
  01f9a:  efe2af99   jal       t0, 0x134                       ; -> __riscv_save_2
  01f9e:  8545       c.li      a1, 1
  01fa0:  1305d003   addi      a0, zero, 0x3d
  01fa4:  ef102019   jal       0x3136                          ; -> RCC_APB2PeriphClockCmd
  01fa8:  b7150140   lui       a1, 0x40011                     ; 0x40011000 GPIOC
  01fac:  fd57       c.li      a5, -1
  01fae:  13860580   addi      a2, a1, -0x800                  ; = 0x40010800 GPIOA+0x0
  01fb2:  5cc6       c.sw      a5, 0xc(a2)                     ; GPIOA+0xC
  01fb4:  938605c0   addi      a3, a1, -0x400                  ; = 0x40010C00 GPIOB+0x0
  01fb8:  dcc6       c.sw      a5, 0xc(a3)                     ; GPIOB+0xC
  01fba:  dcc5       c.sw      a5, 0xc(a1)                     ; GPIOC+0xC
  01fbc:  13870540   addi      a4, a1, 0x400                   ; = 0x40011400 GPIOD+0x0
  01fc0:  5cc7       c.sw      a5, 0xc(a4)                     ; GPIOD+0xC
  01fc2:  b7978888   lui       a5, 0x88889                     ; 0x88889000
  01fc6:  93878788   addi      a5, a5, -0x778                  ; = 0x88888888
  01fca:  1cc2       c.sw      a5, 0(a2)                       ; GPIOA+0x0
  01fcc:  5cc2       c.sw      a5, 4(a2)                       ; GPIOA+0x4
  01fce:  9cc2       c.sw      a5, 0(a3)                       ; GPIOB+0x0
  01fd0:  dcc2       c.sw      a5, 4(a3)                       ; GPIOB+0x4
  01fd2:  9cc1       c.sw      a5, 0(a1)                       ; GPIOC+0x0
  01fd4:  dcc1       c.sw      a5, 4(a1)                       ; GPIOC+0x4
  01fd6:  1cc3       c.sw      a5, 0(a4)                       ; GPIOD+0x0
  01fd8:  5cc3       c.sw      a5, 4(a4)                       ; GPIOD+0x4
  01fda:  6fe02f98   j         0x15c                           ; -> 0x15c

goto_sleep:
  01fde:  efe26f95   jal       t0, 0x134                       ; -> __riscv_save_2
  01fe2:  37053000   lui       a0, 0x300                       ; 0x00300000
  01fe6:  8545       c.li      a1, 1
  01fe8:  13050540   addi      a0, a0, 0x400                   ; = 0x00300400
  01fec:  ef00f071   jal       0x2f0a                          ; -> GPIO_PinRemapConfig
  01ff0:  eff01fda   jal       0x1d90                          ; -> led_clear_all2
  01ff4:  eff07fb6   jal       0x1b5a                          ; -> matrix_start
  01ff8:  1545       c.li      a0, 5
  01ffa:  ef10402c   jal       0x32be                          ; -> Delay_Ms
  01ffe:  eff03fc0   jal       0x1c00                          ; -> matrix_off
  02002:  efe0afce   jal       0x4ec                           ; -> accel_sleep_config
  02006:  513f       c.jal     0x1f9a                          ; -> gpio_all_lowpower
  02008:  eff09fbf   jal       0x1c00                          ; -> matrix_off
  0200c:  eff0fff1   jal       0x1f2a                          ; -> exti_wake_config
  02010:  8545       c.li      a1, 1
  02012:  37050010   lui       a0, 0x10000                     ; 0x10000000
  02016:  ef108013   jal       0x314e                          ; -> RCC_APB1PeriphClockCmd
  0201a:  8545       c.li      a1, 1
  0201c:  2e85       c.mv      a0, a1
  0201e:  ef106006   jal       0x3084                          ; -> PWR_EnterSTOPMode
  02022:  b707efbe   lui       a5, 0xbeef0                     ; 0xBEEF0000
  02026:  37e700e0   lui       a4, 0xe000e                     ; 0xE000E000 PFIC
  0202a:  93870708   addi      a5, a5, 0x80                    ; = 0xBEEF0080
  0202e:  3cc7       c.sw      a5, 0x48(a4)                    ; PFIC+0x48
  02030:  6fe0cf92   j         0x15c                           ; -> 0x15c

read_accel:
  02034:  efe24f8e   jal       t0, 0x118                       ; -> __riscv_save_4
  02038:  4111       c.addi    sp, -0x10
  0203a:  1306e100   addi      a2, sp, 0xe
  0203e:  aa84       c.mv      s1, a0
  02040:  2e89       c.mv      s2, a1
  02042:  1305a100   addi      a0, sp, 0xa
  02046:  6c00       c.addi4spn a1, sp, 0xc
  02048:  efe0efcc   jal       0x516                           ; -> accel_read_xyz
  0204c:  0315c100   lh        a0, 0xc(sp)
  02050:  3305a040   neg       a0, a0
  02054:  ef10f06c   jal       0x3f22                          ; -> __floatsisf
  02058:  83a54181   lw        a1, -0x7ec(gp)                  ; g_f_0_35
  0205c:  ef103011   jal       0x396e                          ; -> __mulsf3
  02060:  aa89       c.mv      s3, a0
  02062:  0315a100   lh        a0, 0xa(sp)
  02066:  ef10d06b   jal       0x3f22                          ; -> __floatsisf
  0206a:  83a54181   lw        a1, -0x7ec(gp)                  ; g_f_0_35
  0206e:  ef101010   jal       0x396e                          ; -> __mulsf3
  02072:  83a58181   lw        a1, -0x7e8(gp)                  ; g_f_2pow24
  02076:  ef10900f   jal       0x396e                          ; -> __mulsf3
  0207a:  ef10d064   jal       0x3ec6                          ; -> __fixsfsi
  0207e:  83a58181   lw        a1, -0x7e8(gp)                  ; g_f_2pow24
  02082:  88c0       c.sw      a0, 0(s1)
  02084:  4e85       c.mv      a0, s3
  02086:  ef10900e   jal       0x396e                          ; -> __mulsf3
  0208a:  ef10d063   jal       0x3ec6                          ; -> __fixsfsi
  0208e:  2320a900   sw        a0, 0(s2)
  02092:  4101       c.addi    sp, 0x10
  02094:  6fe0cf8b   j         0x150                           ; -> 0x150

main:
  02098:  efe28f86   jal       t0, 0x100                       ; -> __riscv_save_12
  0209c:  5d71       c.addi16sp sp, -0x50
  0209e:  0545       c.li      a0, 1
  020a0:  ef00b077   jal       0x301a                          ; -> NVIC_PriorityGroupConfig
  020a4:  ef00301e   jal       0x2a86                          ; -> SystemCoreClockUpdate
  020a8:  ef10a01b   jal       0x3262                          ; -> Delay_Init
  020ac:  1305d007   addi      a0, zero, 0x7d
  020b0:  ef10600b   jal       0x3166                          ; -> RCC_GetFlagStatus
  020b4:  29c1       c.beqz    a0, 0x20f6                      ; -> 0x20f6
  020b6:  ef007075   jal       0x300c                          ; -> IWDG_ReloadCounter
  020ba:  ef10200d   jal       0x318c                          ; -> RCC_ClearFlag
  020be:  eff0dfed   jal       0x1f9a                          ; -> gpio_all_lowpower
  020c2:  efe04fb6   jal       0x426                           ; -> accel_init
  020c6:  efe0efaf   jal       0x3c4                           ; -> accel_clear_int
  020ca:  eff01fe6   jal       0x1f2a                          ; -> exti_wake_config
  020ce:  8545       c.li      a1, 1
  020d0:  37050010   lui       a0, 0x10000                     ; 0x10000000
  020d4:  3704efbe   lui       s0, 0xbeef0                     ; 0xBEEF0000
  020d8:  ef106007   jal       0x314e                          ; -> RCC_APB1PeriphClockCmd
  020dc:  b7e400e0   lui       s1, 0xe000e                     ; 0xE000E000 PFIC
  020e0:  13040408   addi      s0, s0, 0x80                    ; = 0xBEEF0080
  020e4:  0545       c.li      a0, 1
  020e6:  ef10a002   jal       0x3110                          ; -> PWR_ClearFlag
  020ea:  8545       c.li      a1, 1
  020ec:  2e85       c.mv      a0, a1
  020ee:  ef007079   jal       0x3084                          ; -> PWR_EnterSTOPMode
  020f2:  a0c4       c.sw      s0, 0x48(s1)                    ; PFIC+0x48
  020f4:  c5bf       c.j       0x20e4                          ; -> 0x20e4
  020f6:  ef106009   jal       0x318c                          ; -> RCC_ClearFlag
  020fa:  8545       c.li      a1, 1
  020fc:  2e85       c.mv      a0, a1
  020fe:  82c2       c.swsp    zero, 0x44(sp)
  02100:  82c4       c.swsp    zero, 0x48(sp)
  02102:  23160104   sh        zero, 0x4c(sp)
  02106:  02de       c.swsp    zero, 0x3c(sp)
  02108:  82c0       c.swsp    zero, 0x40(sp)
  0210a:  ef104004   jal       0x314e                          ; -> RCC_APB1PeriphClockCmd
  0210e:  83a78180   lw        a5, -0x7f8(gp)                  ; g_SystemCoreClock
  02112:  0967       c.lui     a4, 2                           ; 0x00002000
  02114:  13070771   addi      a4, a4, 0x710                   ; = 0x00002710
  02118:  b3d7e702   divu      a5, a5, a4
  0211c:  cc00       c.addi4spn a1, sp, 0x44
  0211e:  37050040   lui       a0, 0x40000                     ; 0x40000000 TIM2
  02122:  23130104   sh        zero, 0x46(sp)
  02126:  4169       c.lui     s2, 0x10                        ; 0x00010000
  02128:  b709efbe   lui       s3, 0xbeef0                     ; 0xBEEF0000
  0212c:  116b       c.lui     s6, 4                           ; 0x00004000
  0212e:  6d19       c.addi    s2, -5                          ; = 0x0000FFFB
  02130:  b7eb00e0   lui       s7, 0xe000e                     ; 0xE000E000 PFIC
  02134:  93890908   addi      s3, s3, 0x80                    ; = 0xBEEF0080
  02138:  fd17       c.addi    a5, -1
  0213a:  2312f104   sh        a5, 0x44(sp)
  0213e:  a547       c.li      a5, 9
  02140:  bec4       c.swsp    a5, 0x48(sp)
  02142:  ef10a005   jal       0x319c                          ; -> TIM_TimeBaseInit
  02146:  8545       c.li      a1, 1
  02148:  37050040   lui       a0, 0x40000                     ; 0x40000000 TIM2
  0214c:  ef10e010   jal       0x325a                          ; -> TIM_ClearITPendingBit
  02150:  0546       c.li      a2, 1
  02152:  b285       c.mv      a1, a2
  02154:  37050040   lui       a0, 0x40000                     ; 0x40000000 TIM2
  02158:  ef10200c   jal       0x321a                          ; -> TIM_ITConfig
  0215c:  9307c022   addi      a5, zero, 0x22c
  02160:  8545       c.li      a1, 1
  02162:  231ef102   sh        a5, 0x3c(sp)
  02166:  6818       c.addi4spn a0, sp, 0x3c
  02168:  8947       c.li      a5, 2
  0216a:  230ff102   sb        a5, 0x3e(sp)
  0216e:  aec0       c.swsp    a1, 0x40(sp)
  02170:  ef00106b   jal       0x3020                          ; -> NVIC_Init
  02174:  8545       c.li      a1, 1
  02176:  37050040   lui       a0, 0x40000                     ; 0x40000000 TIM2
  0217a:  ef10c008   jal       0x3206                          ; -> TIM_Cmd
  0217e:  eff0dfe1   jal       0x1f9a                          ; -> gpio_all_lowpower
  02182:  7165       c.lui     a0, 0x1c                        ; 0x0001C000
  02184:  13050520   addi      a0, a0, 0x200                   ; = 0x0001C200
  02188:  ef10c016   jal       0x32f4                          ; -> USART_Printf_Init
  0218c:  eff0ffd9   jal       0x1f2a                          ; -> exti_wake_config
  02190:  efe0afcb   jal       0x64a                           ; -> flip_init
  02194:  eff0effd   jal       0x1972                          ; -> matrix_init
  02198:  eff03f9c   jal       0x1b5a                          ; -> matrix_start
  0219c:  efe0afa8   jal       0x426                           ; -> accel_init
  021a0:  631e050c   bnez      a0, 0x227c                      ; -> 0x227c
  021a4:  efe03fcb   jal       0xe56                           ; -> flip_transfer_to_grid
  021a8:  efe09fae   jal       0xc90                           ; -> flip_update_density
  021ac:  cc00       c.addi4spn a1, sp, 0x44
  021ae:  6818       c.addi4spn a0, sp, 0x3c
  021b0:  eff05fe8   jal       0x2034                          ; -> read_accel
  021b4:  9647       c.lwsp    a5, 0x44(sp)
  021b6:  7257       c.lwsp    a4, 0x3c(sp)
  021b8:  23a0f18a   sw        a5, -0x760(gp)                  ; g_last_gy
  021bc:  23acf188   sw        a5, -0x768(gp)                  ; g_ref_gy
  021c0:  23a2e18a   sw        a4, -0x75c(gp)                  ; g_last_gx
  021c4:  23aee188   sw        a4, -0x764(gp)                  ; g_ref_gx
  021c8:  eff03faf   jal       0x1cba                          ; -> load_mode
  021cc:  b7070020   lui       a5, 0x20000                     ; 0x20000000 g_cfg_hi
  021d0:  23a2a708   sw        a0, 0x84(a5)                    ; g_mode
  021d4:  631e050e   bnez      a0, 0x22d0                      ; -> 0x22d0
  021d8:  eff05fb1   jal       0x1cec                          ; -> heart_particles_init
  021dc:  83a74183   lw        a5, -0x7cc(gp)                  ; g_f_0_12
  021e0:  3ecc       c.swsp    a5, 0x18(sp)
  021e2:  83a7c182   lw        a5, -0x7d4(gp)                  ; g_f_14
  021e6:  3ece       c.swsp    a5, 0x1c(sp)
  021e8:  cc00       c.addi4spn a1, sp, 0x44
  021ea:  6818       c.addi4spn a0, sp, 0x3c
  021ec:  eff09fe4   jal       0x2034                          ; -> read_accel
  021f0:  03a7418a   lw        a4, -0x75c(gp)                  ; g_last_gx
  021f4:  7259       c.lwsp    s2, 0x3c(sp)
  021f6:  9649       c.lwsp    s3, 0x44(sp)
  021f8:  03a4018a   lw        s0, -0x760(gp)                  ; g_last_gy
  021fc:  330ce940   sub       s8, s2, a4
  02200:  9357fc41   srai      a5, s8, 0x1f
  02204:  33848940   sub       s0, s3, s0
  02208:  9356f441   srai      a3, s0, 0x1f
  0220c:  33c68701   xor       a2, a5, s8
  02210:  1d8e       c.sub     a2, a5
  02212:  b3c78600   xor       a5, a3, s0
  02216:  958f       c.sub     a5, a3
  02218:  330af600   add       s4, a2, a5
  0221c:  83a7c189   lw        a5, -0x764(gp)                  ; g_ref_gx
  02220:  83a5818a   lw        a1, -0x758(gp)                  ; g_millis
  02224:  b307f940   sub       a5, s2, a5
  02228:  93d6f741   srai      a3, a5, 0x1f
  0222c:  b58f       c.xor     a5, a3
  0222e:  958f       c.sub     a5, a3
  02230:  83a68189   lw        a3, -0x768(gp)                  ; g_ref_gy
  02234:  03a5c185   lw        a0, -0x7a4(gp)                  ; g_prev_ms
  02238:  23a2218b   sw        s2, -0x75c(gp)                  ; g_last_gx
  0223c:  b386d940   sub       a3, s3, a3
  02240:  93d8f641   srai      a7, a3, 0x1f
  02244:  b3c6d800   xor       a3, a7, a3
  02248:  b3861641   sub       a3, a3, a7
  0224c:  b697       c.add     a5, a3
  0224e:  b7060004   lui       a3, 0x4000                      ; 0x04000000
  02252:  23aeb184   sw        a1, -0x7a4(gp)                  ; g_prev_ms
  02256:  23a0318b   sw        s3, -0x760(gp)                  ; g_last_gy
  0225a:  8506       c.addi    a3, 1                           ; = 0x04000001
  0225c:  6359da08   bge       s4,a3, 0x22ee                   ; -> 0x22ee
  02260:  63d7d708   bge       a5,a3, 0x22ee                   ; -> 0x22ee
  02264:  23aa0188   sw        zero, -0x76c(gp)                ; g_moving_ms
  02268:  83a6c188   lw        a3, -0x774(gp)                  ; g_last_activity_ms
  0226c:  83a7818a   lw        a5, -0x758(gp)                  ; g_millis
  02270:  958f       c.sub     a5, a3
  02272:  23a8f188   sw        a5, -0x770(gp)                  ; g_idle_ms
  02276:  23a6f18a   sw        a5, -0x754(gp)                  ; g_idle_ms_copy
  0227a:  51a0       c.j       0x22fe                          ; -> 0x22fe
  0227c:  c164       c.lui     s1, 0x10                        ; 0x00010000
  0227e:  eff03f98   jal       0x1c00                          ; -> matrix_off
  02282:  930a0b65   addi      s5, s6, 0x650
  02286:  eff0bfb0   jal       0x1d90                          ; -> led_clear_all2
  0228a:  d114       c.addi    s1, -0xc                        ; = 0x0000FFF4
  0228c:  1384040f   addi      s0, s1, 0xf0                    ; = 0x000100E4
  02290:  4204       c.slli    s0, 0x10
  02292:  4180       c.srli    s0, 0x10
  02294:  568a       c.mv      s4, s5
  02296:  83470a00   lbu       a5, 0(s4)
  0229a:  89c7       c.beqz    a5, 0x22a4                      ; -> 0x22a4
  0229c:  8545       c.li      a1, 1
  0229e:  2285       c.mv      a0, s0
  022a0:  eff06fde   jal       0x1886                          ; -> led_set_pixel
  022a4:  4114       c.addi    s0, -0x10
  022a6:  4204       c.slli    s0, 0x10
  022a8:  4180       c.srli    s0, 0x10
  022aa:  050a       c.addi    s4, 1
  022ac:  e31594fe   bne       s0,s1, 0x2296                   ; -> 0x2296
  022b0:  0504       c.addi    s0, 1
  022b2:  93140401   slli      s1, s0, 0x10
  022b6:  c180       c.srli    s1, 0x10
  022b8:  bd0a       c.addi    s5, 0xf
  022ba:  e39924fd   bne       s1,s2, 0x228c                   ; -> 0x228c
  022be:  eff0df89   jal       0x1b5a                          ; -> matrix_start
  022c2:  1305803e   addi      a0, zero, 0x3e8
  022c6:  ef00907f   jal       0x32be                          ; -> Delay_Ms
  022ca:  23a43b05   sw        s3, 0x48(s7)
  022ce:  f9b5       c.j       0x219c                          ; -> 0x219c
  022d0:  8547       c.li      a5, 1
  022d2:  631bf500   bne       a0,a5, 0x22e8                   ; -> 0x22e8
  022d6:  efe04fb7   jal       0x64a                           ; -> flip_init
  022da:  efe0dfb7   jal       0xe56                           ; -> flip_transfer_to_grid
  022de:  efe03f9b   jal       0xc90                           ; -> flip_update_density
  022e2:  eff03f9b   jal       0x1c94                          ; -> activity_reset
  022e6:  ddbd       c.j       0x21dc                          ; -> 0x21dc
  022e8:  efe02fb0   jal       0x5ea                           ; -> love_start
  022ec:  c5bd       c.j       0x21dc                          ; -> 0x21dc
  022ee:  83a64189   lw        a3, -0x76c(gp)                  ; g_moving_ms
  022f2:  9307300b   addi      a5, zero, 0xb3
  022f6:  63f8d710   bgeu      a5,a3, 0x2406                   ; -> 0x2406
  022fa:  eff0bf99   jal       0x1c94                          ; -> activity_reset
  022fe:  83a7818a   lw        a5, -0x758(gp)                  ; g_millis
  02302:  83a60188   lw        a3, -0x780(gp)                  ; g_shake_lockout_until
  02306:  9d8e       c.sub     a3, a5
  02308:  635cd010   blez      a3, 0x2420                      ; -> 0x2420
  0230c:  23ae0186   sw        zero, -0x784(gp)                ; g_shake_start
  02310:  23a80186   sw        zero, -0x790(gp)                ; g_shake_dx
  02314:  23ac0186   sw        zero, -0x788(gp)                ; g_shake_last
  02318:  238a0186   sb        zero, -0x78c(gp)                ; g_shake_count
  0231c:  23a60186   sw        zero, -0x794(gp)                ; g_shake_dy
  02320:  23a20188   sw        zero, -0x77c(gp)                ; g_post_shake
  02324:  b7070020   lui       a5, 0x20000                     ; 0x20000000 g_cfg_hi
  02328:  03a74708   lw        a4, 0x84(a5)                    ; g_mode
  0232c:  6319074a   bnez      a4, 0x27de                      ; -> 0x27de
  02330:  37070004   lui       a4, 0x4000                      ; 0x04000000
  02334:  83c70186   lbu       a5, -0x7a0(gp)                  ; g_fx_state
  02338:  63574717   bge       a4,s4, 0x24a6                   ; -> 0x24a6
  0233c:  0547       c.li      a4, 1
  0233e:  639fe700   bne       a5,a4, 0x235c                   ; -> 0x235c
  02342:  03c78186   lbu       a4, -0x798(gp)                  ; g_fx_count
  02346:  b7370020   lui       a5, 0x20003                     ; 0x20003000 SRAM
  0234a:  9387073d   addi      a5, a5, 0x3d0                   ; = 0x200033D0 SRAM+0x33D0
  0234e:  631d0712   bnez      a4, 0x2488                      ; -> 0x2488
  02352:  8947       c.li      a5, 2
  02354:  2380f186   sb        a5, -0x7a0(gp)                  ; g_fx_state
  02358:  23a40188   sw        zero, -0x778(gp)                ; g_fx_timer
  0235c:  02c4       c.swsp    zero, 8(sp)
  0235e:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  02362:  8145       c.li      a1, 0
  02364:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  02368:  ef00f069   jal       0x3206                          ; -> TIM_Cmd
  0236c:  8567       c.lui     a5, 1                           ; 0x00001000
  0236e:  37e700e0   lui       a4, 0xe000e                     ; 0xE000E000 PFIC
  02372:  93870780   addi      a5, a5, -0x800                  ; = 0x00000800
  02376:  2322f718   sw        a5, 0x184(a4)                   ; PFIC+0x184
  0237a:  0f100000   fence.i   
  0237e:  93070020   addi      a5, zero, 0x200
  02382:  2322f718   sw        a5, 0x184(a4)                   ; PFIC+0x184
  02386:  0f100000   fence.i   
  0238a:  83c70186   lbu       a5, -0x7a0(gp)                  ; g_fx_state
  0238e:  0547       c.li      a4, 1
  02390:  6394e72c   bne       a5,a4, 0x2658                   ; -> 0x2658
  02394:  83dd8186   lhu       s11, -0x798(gp)                 ; g_fx_count
  02398:  b7370020   lui       a5, 0x20003                     ; 0x20003000 SRAM
  0239c:  9389073d   addi      s3, a5, 0x3d0                   ; = 0x200033D0 SRAM+0x33D0
  023a0:  83a78182   lw        a5, -0x7d8(gp)                  ; g_f_0_035
  023a4:  0144       c.li      s0, 0
  023a6:  3ec8       c.swsp    a5, 0x10(sp)
  023a8:  83a70183   lw        a5, -0x7d0(gp)                  ; g_f_0_7
  023ac:  b70a0080   lui       s5, 0x80000                     ; 0x80000000
  023b0:  3eca       c.swsp    a5, 0x14(sp)
  023b2:  83a74181   lw        a5, -0x7ec(gp)                  ; g_f_0_35
  023b6:  3ec6       c.swsp    a5, 0xc(sp)
  023b8:  631db41f   bne       s0,s11, 0x25b2                  ; -> 0x25b2
  023bc:  eff0bf9f   jal       0x1db6                          ; -> heart_render_particles
  023c0:  8567       c.lui     a5, 1                           ; 0x00001000
  023c2:  37e700e0   lui       a4, 0xe000e                     ; 0xE000E000 PFIC
  023c6:  93870780   addi      a5, a5, -0x800                  ; = 0x00000800
  023ca:  2322f710   sw        a5, 0x104(a4)                   ; PFIC+0x104
  023ce:  37350140   lui       a0, 0x40013                     ; 0x40013000 SPI1
  023d2:  93070020   addi      a5, zero, 0x200
  023d6:  2322f710   sw        a5, 0x104(a4)                   ; PFIC+0x104
  023da:  8545       c.li      a1, 1
  023dc:  130505c0   addi      a0, a0, -0x400                  ; = 0x40012C00 TIM1+0x0
  023e0:  ef007062   jal       0x3206                          ; -> TIM_Cmd
  023e4:  a247       c.lwsp    a5, 8(sp)
  023e6:  6387073e   beqz      a5, 0x27d4                      ; -> 0x27d4
  023ea:  03c70186   lbu       a4, -0x7a0(gp)                  ; g_fx_state
  023ee:  8547       c.li      a5, 1
  023f0:  6314f700   bne       a4,a5, 0x23f8                   ; -> 0x23f8
  023f4:  23a40188   sw        zero, -0x778(gp)                ; g_fx_timer
  023f8:  a3850186   sb        zero, -0x795(gp)                ; g_exti_flag
  023fc:  efd09ffc   jal       0x3c4                           ; -> accel_clear_int
  02400:  eff0ffbd   jal       0x1fde                          ; -> goto_sleep
  02404:  d5b3       c.j       0x21e8                          ; -> 0x21e8
  02406:  b387a540   sub       a5, a1, a0
  0240a:  6393a500   bne       a1,a0, 0x2410                   ; -> 0x2410
  0240e:  8547       c.li      a5, 1
  02410:  b697       c.add     a5, a3
  02412:  23aaf188   sw        a5, -0x76c(gp)                  ; g_moving_ms
  02416:  9306300b   addi      a3, zero, 0xb3
  0241a:  e3f7f6e4   bgeu      a3,a5, 0x2268                   ; -> 0x2268
  0241e:  f1bd       c.j       0x22fa                          ; -> 0x22fa
  02420:  83c64187   lbu       a3, -0x78c(gp)                  ; g_shake_count
  02424:  8dc6       c.beqz    a3, 0x244e                      ; -> 0x244e
  02426:  83a6c187   lw        a3, -0x784(gp)                  ; g_shake_start
  0242a:  03a5818a   lw        a0, -0x758(gp)                  ; g_millis
  0242e:  158d       c.sub     a0, a3
  02430:  8566       c.lui     a3, 1                           ; 0x00001000
  02432:  9386469c   addi      a3, a3, -0x63c                  ; = 0x000009C4
  02436:  63fda644   bgeu      a3,a0, 0x2890                   ; -> 0x2890
  0243a:  23ac0186   sw        zero, -0x788(gp)                ; g_shake_last
  0243e:  23a80186   sw        zero, -0x790(gp)                ; g_shake_dx
  02442:  23ae0186   sw        zero, -0x784(gp)                ; g_shake_start
  02446:  238a0186   sb        zero, -0x78c(gp)                ; g_shake_count
  0244a:  23a60186   sw        zero, -0x794(gp)                ; g_shake_dy
  0244e:  b7060009   lui       a3, 0x9000                      ; 0x09000000
  02452:  6341da52   blt       s4,a3, 0x2974                   ; -> 0x2974
  02456:  83a5818a   lw        a1, -0x758(gp)                  ; g_millis
  0245a:  23aeb186   sw        a1, -0x784(gp)                  ; g_shake_start
  0245e:  83a5818a   lw        a1, -0x758(gp)                  ; g_millis
  02462:  23acb186   sw        a1, -0x788(gp)                  ; g_shake_last
  02466:  09a8       c.j       0x2478                          ; -> 0x2478
  02468:  83a6818a   lw        a3, -0x758(gp)                  ; g_millis
  0246c:  23aed186   sw        a3, -0x784(gp)                  ; g_shake_start
  02470:  83a6818a   lw        a3, -0x758(gp)                  ; g_millis
  02474:  23acd186   sw        a3, -0x788(gp)                  ; g_shake_last
  02478:  8546       c.li      a3, 1
  0247a:  23a88187   sw        s8, -0x790(gp)                  ; g_shake_dx
  0247e:  238ad186   sb        a3, -0x78c(gp)                  ; g_shake_count
  02482:  23a68186   sw        s0, -0x794(gp)                  ; g_shake_dy
  02486:  69bd       c.j       0x2320                          ; -> 0x2320
  02488:  d107       c.addi    a5, 0x14
  0248a:  93767700   andi      a3, a4, 7
  0248e:  238fd7fe   sb        a3, -2(a5)
  02492:  7d17       c.addi    a4, -1
  02494:  93060000   mv        a3, zero
  02498:  23aad7fe   sw        a3, -0xc(a5)
  0249c:  23acd7fe   sw        a3, -8(a5)
  024a0:  1377f70f   andi      a4, a4, 0xff
  024a4:  6db5       c.j       0x234e                          ; -> 0x234e
  024a6:  6396070e   bnez      a5, 0x2592                      ; -> 0x2592
  024aa:  03a70189   lw        a4, -0x770(gp)                  ; g_idle_ms
  024ae:  8967       c.lui     a5, 2                           ; 0x00002000
  024b0:  9387f770   addi      a5, a5, 0x70f                   ; = 0x0000270F
  024b4:  e3f4e7ea   bgeu      a5,a4, 0x235c                   ; -> 0x235c
  024b8:  83d68186   lhu       a3, -0x798(gp)                  ; g_fx_count
  024bc:  83a70182   lw        a5, -0x7e0(gp)                  ; g_f_0_008
  024c0:  373c0020   lui       s8, 0x20003                     ; 0x20003000 SRAM
  024c4:  130c0c3d   addi      s8, s8, 0x3d0                   ; = 0x200033D0 SRAM+0x33D0
  024c8:  3ec2       c.swsp    a5, 4(sp)
  024ca:  83a74182   lw        a5, -0x7dc(gp)                  ; g_f_0_055
  024ce:  814d       c.li      s11, 0
  024d0:  8d49       c.li      s3, 3
  024d2:  3ec6       c.swsp    a5, 0xc(sp)
  024d4:  83a70181   lw        a5, -0x7f0(gp)                  ; g_f_0_5
  024d8:  154a       c.li      s4, 5
  024da:  9d48       c.li      a7, 7
  024dc:  4943       c.li      t1, 0x12
  024de:  2d4e       c.li      t3, 0xb
  024e0:  930e5002   addi      t4, zero, 0x25
  024e4:  454f       c.li      t5, 0x11
  024e6:  b70a0080   lui       s5, 0x80000                     ; 0x80000000
  024ea:  3ec4       c.swsp    a5, 8(sp)
  024ec:  93970d01   slli      a5, s11, 0x10
  024f0:  c183       c.srli    a5, 0x10
  024f2:  63e4d700   bltu      a5,a3, 0x24fa                   ; -> 0x24fa
  024f6:  8547       c.li      a5, 1
  024f8:  b1bd       c.j       0x2354                          ; -> 0x2354
  024fa:  03471c01   lbu       a4, 0x11(s8)
  024fe:  03440c01   lbu       s0, 0x10(s8)
  02502:  36ca       c.swsp    a3, 0x14(sp)
  02504:  33054703   mul       a0, a4, s4
  02508:  3ac8       c.swsp    a4, 0x10(sp)
  0250a:  510c       c.addi    s8, 0x14
  0250c:  b3053403   mul       a1, s0, s3
  02510:  aa95       c.add     a1, a0
  02512:  33851d03   mul       a0, s11, a7
  02516:  aa95       c.add     a1, a0
  02518:  b3f56502   remu      a1, a1, t1
  0251c:  3305c403   mul       a0, s0, t3
  02520:  230fbcfe   sb        a1, -2(s8)
  02524:  b385dd03   mul       a1, s11, t4
  02528:  2e95       c.add     a0, a1
  0252a:  b305e703   mul       a1, a4, t5
  0252e:  2e95       c.add     a0, a1
  02530:  7d89       c.andi    a0, 0x1f
  02532:  4115       c.addi    a0, -0x10
  02534:  ef10f01e   jal       0x3f22                          ; -> __floatsisf
  02538:  9245       c.lwsp    a1, 4(sp)
  0253a:  ef104043   jal       0x396e                          ; -> __mulsf3
  0253e:  232aacfe   sw        a0, -0xc(s8)
  02542:  33858d00   add       a0, s11, s0
  02546:  1d89       c.andi    a0, 7
  02548:  ef105029   jal       0x3fdc                          ; -> __floatunsisf
  0254c:  9245       c.lwsp    a1, 4(sp)
  0254e:  850d       c.addi    s11, 1
  02550:  ef10e041   jal       0x396e                          ; -> __mulsf3
  02554:  b245       c.lwsp    a1, 0xc(sp)
  02556:  ef10a000   jal       0x3560                          ; -> __addsf3
  0255a:  33c5aa00   xor       a0, s5, a0
  0255e:  232cacfe   sw        a0, -8(s8)
  02562:  2285       c.mv      a0, s0
  02564:  ef109027   jal       0x3fdc                          ; -> __floatunsisf
  02568:  a245       c.lwsp    a1, 8(sp)
  0256a:  ef00707f   jal       0x3560                          ; -> __addsf3
  0256e:  2326acfe   sw        a0, -0x14(s8)
  02572:  4245       c.lwsp    a0, 0x10(sp)
  02574:  ef109026   jal       0x3fdc                          ; -> __floatunsisf
  02578:  a245       c.lwsp    a1, 8(sp)
  0257a:  ef00707e   jal       0x3560                          ; -> __addsf3
  0257e:  2328acfe   sw        a0, -0x10(s8)
  02582:  d246       c.lwsp    a3, 0x14(sp)
  02584:  9d48       c.li      a7, 7
  02586:  4943       c.li      t1, 0x12
  02588:  2d4e       c.li      t3, 0xb
  0258a:  930e5002   addi      t4, zero, 0x25
  0258e:  454f       c.li      t5, 0x11
  02590:  b1bf       c.j       0x24ec                          ; -> 0x24ec
  02592:  0547       c.li      a4, 1
  02594:  e394e7dc   bne       a5,a4, 0x235c                   ; -> 0x235c
  02598:  83a78188   lw        a5, -0x778(gp)                  ; g_fx_timer
  0259c:  93872703   addi      a5, a5, 0x32
  025a0:  23a4f188   sw        a5, -0x778(gp)                  ; g_fx_timer
  025a4:  0567       c.lui     a4, 1                           ; 0x00001000
  025a6:  1307379c   addi      a4, a4, -0x63d                  ; = 0x000009C3
  025aa:  b337f700   sltu      a5, a4, a5
  025ae:  3ec4       c.swsp    a5, 8(sp)
  025b0:  7db3       c.j       0x235e                          ; -> 0x235e
  025b2:  03c72901   lbu       a4, 0x12(s3)
  025b6:  09cb       c.beqz    a4, 0x25c8                      ; -> 0x25c8
  025b8:  7d17       c.addi    a4, -1
  025ba:  2389e900   sb        a4, 0x12(s3)
  025be:  0504       c.addi    s0, 1
  025c0:  4204       c.slli    s0, 0x10
  025c2:  4180       c.srli    s0, 0x10
  025c4:  d109       c.addi    s3, 0x14
  025c6:  cdbb       c.j       0x23b8                          ; -> 0x23b8
  025c8:  c245       c.lwsp    a1, 0x10(sp)
  025ca:  03a5c900   lw        a0, 0xc(s3)
  025ce:  ef10605d   jal       0x3ba4                          ; -> __subsf3
  025d2:  03aa8900   lw        s4, 8(s3)
  025d6:  83a50900   lw        a1, 0(s3)
  025da:  2a8c       c.mv      s8, a0
  025dc:  23a6a900   sw        a0, 0xc(s3)
  025e0:  5285       c.mv      a0, s4
  025e2:  ef00f077   jal       0x3560                          ; -> __addsf3
  025e6:  83a54900   lw        a1, 4(s3)
  025ea:  2ac2       c.swsp    a0, 4(sp)
  025ec:  23a0a900   sw        a0, 0(s3)
  025f0:  6285       c.mv      a0, s8
  025f2:  ef00f076   jal       0x3560                          ; -> __addsf3
  025f6:  23a2a900   sw        a0, 4(s3)
  025fa:  2a8c       c.mv      s8, a0
  025fc:  1245       c.lwsp    a0, 4(sp)
  025fe:  93050000   mv        a1, zero
  02602:  ef10002f   jal       0x38f2                          ; -> __lesf2
  02606:  93070000   mv        a5, zero
  0260a:  63490500   bltz      a0, 0x261c                      ; -> 0x261c
  0260e:  f245       c.lwsp    a1, 0x1c(sp)
  02610:  1245       c.lwsp    a0, 4(sp)
  02612:  ef104026   jal       0x3876                          ; -> __gesf2
  02616:  635ca000   blez      a0, 0x262e                      ; -> 0x262e
  0261a:  f247       c.lwsp    a5, 0x1c(sp)
  0261c:  b245       c.lwsp    a1, 0xc(sp)
  0261e:  23a0f900   sw        a5, 0(s3)
  02622:  33c54a01   xor       a0, s5, s4
  02626:  ef108034   jal       0x396e                          ; -> __mulsf3
  0262a:  23a4a900   sw        a0, 8(s3)
  0262e:  93050000   mv        a1, zero
  02632:  6285       c.mv      a0, s8
  02634:  ef10e02b   jal       0x38f2                          ; -> __lesf2
  02638:  e35305f8   bgez      a0, 0x25be                      ; -> 0x25be
  0263c:  03a58900   lw        a0, 8(s3)
  02640:  d245       c.lwsp    a1, 0x14(sp)
  02642:  93070000   mv        a5, zero
  02646:  23a2f900   sw        a5, 4(s3)
  0264a:  23a6f900   sw        a5, 0xc(s3)
  0264e:  ef100032   jal       0x396e                          ; -> __mulsf3
  02652:  23a4a900   sw        a0, 8(s3)
  02656:  a5b7       c.j       0x25be                          ; -> 0x25be
  02658:  8946       c.li      a3, 2
  0265a:  6396d710   bne       a5,a3, 0x2766                   ; -> 0x2766
  0265e:  83d78186   lhu       a5, -0x798(gp)                  ; g_fx_count
  02662:  37340020   lui       s0, 0x20003                     ; 0x20003000 SRAM
  02666:  1304043d   addi      s0, s0, 0x3d0                   ; = 0x200033D0 SRAM+0x33D0
  0266a:  3ed4       c.swsp    a5, 0x28(sp)
  0266c:  83a70181   lw        a5, -0x7f0(gp)                  ; g_f_0_5
  02670:  8149       c.li      s3, 0
  02672:  014c       c.li      s8, 0
  02674:  3ec8       c.swsp    a5, 0x10(sp)
  02676:  83a78183   lw        a5, -0x7c8(gp)                  ; g_f_0_38
  0267a:  b70d0080   lui       s11, 0x80000                    ; 0x80000000
  0267e:  3eca       c.swsp    a5, 0x14(sp)
  02680:  a257       c.lwsp    a5, 0x28(sp)
  02682:  639df900   bne       s3,a5, 0x269c                   ; -> 0x269c
  02686:  e36b3cd3   bltu      s8,s3, 0x23bc                   ; -> 0x23bc
  0268a:  23a20186   sw        zero, -0x79c(gp)                ; g_heart_frame
  0268e:  23800186   sb        zero, -0x7a0(gp)                ; g_fx_state
  02692:  23a40188   sw        zero, -0x778(gp)                ; g_fx_timer
  02696:  eff0efdf   jal       0x1c94                          ; -> activity_reset
  0269a:  0db3       c.j       0x23bc                          ; -> 0x23bc
  0269c:  0828       xw.c.lbu  a0, 0x10(s0)
  0269e:  ef10f013   jal       0x3fdc                          ; -> __floatunsisf
  026a2:  c245       c.lwsp    a1, 0x10(sp)
  026a4:  ef00d06b   jal       0x3560                          ; -> __addsf3
  026a8:  2ad0       c.swsp    a0, 0x20(sp)
  026aa:  0838       xw.c.lbu  a0, 0x11(s0)
  026ac:  ef101013   jal       0x3fdc                          ; -> __floatunsisf
  026b0:  c245       c.lwsp    a1, 0x10(sp)
  026b2:  ef00f06a   jal       0x3560                          ; -> __addsf3
  026b6:  1c40       c.lw      a5, 0(s0)
  026b8:  2ad2       c.swsp    a0, 0x24(sp)
  026ba:  0255       c.lwsp    a0, 0x20(sp)
  026bc:  be85       c.mv      a1, a5
  026be:  3ec2       c.swsp    a5, 4(sp)
  026c0:  ef10404e   jal       0x3ba4                          ; -> __subsf3
  026c4:  5c40       c.lw      a5, 4(s0)
  026c6:  aa8a       c.mv      s5, a0
  026c8:  1255       c.lwsp    a0, 0x24(sp)
  026ca:  be85       c.mv      a1, a5
  026cc:  3ec6       c.swsp    a5, 0xc(sp)
  026ce:  ef10604d   jal       0x3ba4                          ; -> __subsf3
  026d2:  2a8a       c.mv      s4, a0
  026d4:  93050000   mv        a1, zero
  026d8:  5685       c.mv      a0, s5
  026da:  ef108021   jal       0x38f2                          ; -> __lesf2
  026de:  b3c65d01   xor       a3, s11, s5
  026e2:  63430500   bltz      a0, 0x26e8                      ; -> 0x26e8
  026e6:  d686       c.mv      a3, s5
  026e8:  93050000   mv        a1, zero
  026ec:  5285       c.mv      a0, s4
  026ee:  36d6       c.swsp    a3, 0x2c(sp)
  026f0:  ef102020   jal       0x38f2                          ; -> __lesf2
  026f4:  b256       c.lwsp    a3, 0x2c(sp)
  026f6:  33c74d01   xor       a4, s11, s4
  026fa:  63430500   bltz      a0, 0x2700                      ; -> 0x2700
  026fe:  5287       c.mv      a4, s4
  02700:  3c28       xw.c.lbu  a5, 0x12(s0)
  02702:  89cb       c.beqz    a5, 0x2714                      ; -> 0x2714
  02704:  fd17       c.addi    a5, -1
  02706:  3ca8       xw.c.sb   a5, 0x12(s0)
  02708:  8509       c.addi    s3, 1
  0270a:  c209       c.slli    s3, 0x10
  0270c:  93d90901   srli      s3, s3, 0x10
  02710:  5104       c.addi    s0, 0x14
  02712:  bdb7       c.j       0x2680                          ; -> 0x2680
  02714:  e245       c.lwsp    a1, 0x18(sp)
  02716:  3685       c.mv      a0, a3
  02718:  3ad6       c.swsp    a4, 0x2c(sp)
  0271a:  ef10801d   jal       0x38f2                          ; -> __lesf2
  0271e:  63530502   bgez      a0, 0x2744                      ; -> 0x2744
  02722:  e245       c.lwsp    a1, 0x18(sp)
  02724:  3255       c.lwsp    a0, 0x2c(sp)
  02726:  ef10c01c   jal       0x38f2                          ; -> __lesf2
  0272a:  635d0500   bgez      a0, 0x2744                      ; -> 0x2744
  0272e:  8257       c.lwsp    a5, 0x20(sp)
  02730:  1cc0       c.sw      a5, 0(s0)
  02732:  9257       c.lwsp    a5, 0x24(sp)
  02734:  5cc0       c.sw      a5, 4(s0)
  02736:  93071c00   addi      a5, s8, 1
  0273a:  139c0701   slli      s8, a5, 0x10
  0273e:  135c0c01   srli      s8, s8, 0x10
  02742:  d9b7       c.j       0x2708                          ; -> 0x2708
  02744:  d245       c.lwsp    a1, 0x14(sp)
  02746:  5685       c.mv      a0, s5
  02748:  ef106022   jal       0x396e                          ; -> __mulsf3
  0274c:  9245       c.lwsp    a1, 4(sp)
  0274e:  ef003061   jal       0x3560                          ; -> __addsf3
  02752:  d245       c.lwsp    a1, 0x14(sp)
  02754:  08c0       c.sw      a0, 0(s0)
  02756:  5285       c.mv      a0, s4
  02758:  ef106021   jal       0x396e                          ; -> __mulsf3
  0275c:  b245       c.lwsp    a1, 0xc(sp)
  0275e:  ef003060   jal       0x3560                          ; -> __addsf3
  02762:  48c0       c.sw      a0, 4(s0)
  02764:  55b7       c.j       0x2708                          ; -> 0x2708
  02766:  83a74186   lw        a5, -0x79c(gp)                  ; g_heart_frame
  0276a:  13861700   addi      a2, a5, 1
  0276e:  23a2c186   sw        a2, -0x79c(gp)                  ; g_heart_frame
  02772:  93064002   addi      a3, zero, 0x24
  02776:  b3f7d702   remu      a5, a5, a3
  0277a:  6379f704   bgeu      a4,a5, 0x27cc                   ; -> 0x27cc
  0277e:  ed17       c.addi    a5, -5
  02780:  6376f704   bgeu      a4,a5, 0x27cc                   ; -> 0x27cc
  02784:  1164       c.lui     s0, 4                           ; 0x00004000
  02786:  1304c47a   addi      s0, s0, 0x7ac                   ; = 0x000047AC
  0278a:  bd49       c.li      s3, 0xf
  0278c:  416c       c.lui     s8, 0x10                        ; 0x00010000
  0278e:  eff02fe0   jal       0x1d90                          ; -> led_clear_all2
  02792:  ce8d       c.mv      s11, s3
  02794:  7d1c       c.addi    s8, -1                          ; = 0x0000FFFF
  02796:  4e8a       c.mv      s4, s3
  02798:  814a       c.li      s5, 0
  0279a:  b3075401   add       a5, s0, s5
  0279e:  9c23       xw.c.lbu  a5, 0x0(a5)
  027a0:  89c7       c.beqz    a5, 0x27aa                      ; -> 0x27aa
  027a2:  8545       c.li      a1, 1
  027a4:  5285       c.mv      a0, s4
  027a6:  eff00f8e   jal       0x1886                          ; -> led_set_pixel
  027aa:  410a       c.addi    s4, 0x10
  027ac:  420a       c.slli    s4, 0x10
  027ae:  850a       c.addi    s5, 1
  027b0:  135a0a01   srli      s4, s4, 0x10
  027b4:  e393baff   bne       s5,s11, 0x279a                  ; -> 0x279a
  027b8:  fd19       c.addi    s3, -1
  027ba:  c209       c.slli    s3, 0x10
  027bc:  93d90901   srli      s3, s3, 0x10
  027c0:  3d04       c.addi    s0, 0xf                         ; = 0x000047BB
  027c2:  e39a89fd   bne       s3,s8, 0x2796                   ; -> 0x2796
  027c6:  eff04fb9   jal       0x1b5a                          ; -> matrix_start
  027ca:  ddbe       c.j       0x23c0                          ; -> 0x23c0
  027cc:  1164       c.lui     s0, 4                           ; 0x00004000
  027ce:  1304c46b   addi      s0, s0, 0x6bc                   ; = 0x000046BC
  027d2:  65bf       c.j       0x278a                          ; -> 0x278a
  027d4:  13052003   addi      a0, zero, 0x32
  027d8:  ef00702e   jal       0x32be                          ; -> Delay_Ms
  027dc:  31b4       c.j       0x21e8                          ; -> 0x21e8
  027de:  83a60189   lw        a3, -0x770(gp)                  ; g_idle_ms
  027e2:  8545       c.li      a1, 1
  027e4:  8967       c.lui     a5, 2                           ; 0x00002000
  027e6:  9387f770   addi      a5, a5, 0x70f                   ; = 0x0000270F
  027ea:  631ab708   bne       a4,a1, 0x287e                   ; -> 0x287e
  027ee:  63f8d700   bgeu      a5,a3, 0x27fe                   ; -> 0x27fe
  027f2:  a3850186   sb        zero, -0x795(gp)                ; g_exti_flag
  027f6:  efd0ffbc   jal       0x3c4                           ; -> accel_clear_int
  027fa:  eff04ffe   jal       0x1fde                          ; -> goto_sleep
  027fe:  0564       c.lui     s0, 1                           ; 0x00001000
  02800:  b7e700e0   lui       a5, 0xe000e                     ; 0xE000E000 PFIC
  02804:  13040480   addi      s0, s0, -0x800                  ; = 0x00000800
  02808:  93870718   addi      a5, a5, 0x180                   ; = 0xE000E180 PFIC+0x180
  0280c:  c0c3       c.sw      s0, 4(a5)                       ; PFIC+0x184
  0280e:  0f100000   fence.i   
  02812:  130a0020   addi      s4, zero, 0x200
  02816:  23a24701   sw        s4, 4(a5)                       ; PFIC+0x184
  0281a:  0f100000   fence.i   
  0281e:  ce85       c.mv      a1, s3
  02820:  4a85       c.mv      a0, s2
  02822:  efe0ef81   jal       0x840                           ; -> flip_integrate
  02826:  0545       c.li      a0, 1
  02828:  efe04f91   jal       0x93c                           ; -> flip_push_apart
  0282c:  efe0afe2   jal       0xe56                           ; -> flip_transfer_to_grid
  02830:  efe00fc6   jal       0xc90                           ; -> flip_update_density
  02834:  2145       c.li      a0, 8
  02836:  efe0ff9e   jal       0x1224                          ; -> flip_solve_incompressibility
  0283a:  efe03fb5   jal       0x138c                          ; -> flip_transfer_to_particles
  0283e:  efe05ff0   jal       0x1742                          ; -> flip_render
  02842:  b7e700e0   lui       a5, 0xe000e                     ; 0xE000E000 PFIC
  02846:  93870710   addi      a5, a5, 0x100                   ; = 0xE000E100 PFIC+0x100
  0284a:  c0c3       c.sw      s0, 4(a5)                       ; PFIC+0x104
  0284c:  23a24701   sw        s4, 4(a5)                       ; PFIC+0x104
  02850:  0946       c.li      a2, 2
  02852:  b7f600e0   lui       a3, 0xe000f                     ; 0xE000F000 SysTick
  02856:  03a78185   lw        a4, -0x7a8(gp)                  ; g_wfi_count
  0285a:  93051700   addi      a1, a4, 1
  0285e:  23acb184   sw        a1, -0x7a8(gp)                  ; g_wfi_count
  02862:  6376e600   bgeu      a2,a4, 0x286e                   ; -> 0x286e
  02866:  23ac0184   sw        zero, -0x7a8(gp)                ; g_wfi_count
  0286a:  6ff0ff97   j         0x21e8                          ; -> 0x21e8
  0286e:  03a706d1   lw        a4, -0x2f0(a3)
  02872:  5d9b       c.andi    a4, -9
  02874:  23a8e6d0   sw        a4, -0x2f0(a3)
  02878:  73005010   wfi       
  0287c:  e9bf       c.j       0x2856                          ; -> 0x2856
  0287e:  e3edd7b6   bltu      a5,a3, 0x23f8                   ; -> 0x23f8
  02882:  5286       c.mv      a2, s4
  02884:  ce85       c.mv      a1, s3
  02886:  4a85       c.mv      a0, s2
  02888:  efd09fd7   jal       0x600                           ; -> love_tick
  0288c:  6ff0df95   j         0x21e8                          ; -> 0x21e8
  02890:  b7060009   lui       a3, 0x9000                      ; 0x09000000
  02894:  6340da0e   blt       s4,a3, 0x2974                   ; -> 0x2974
  02898:  03a58187   lw        a0, -0x788(gp)                  ; g_shake_last
  0289c:  83a6818a   lw        a3, -0x758(gp)                  ; g_millis
  028a0:  898e       c.sub     a3, a0
  028a2:  13056022   addi      a0, zero, 0x226
  028a6:  e361d5bc   bltu      a0,a3, 0x2468                   ; -> 0x2468
  028aa:  93053006   addi      a1, zero, 0x63
  028ae:  63f3d50c   bgeu      a1,a3, 0x2974                   ; -> 0x2974
  028b2:  6285       c.mv      a0, s8
  028b4:  ef001040   jal       0x34b4                          ; -> _IQ24toF
  028b8:  2ac2       c.swsp    a0, 4(sp)
  028ba:  2285       c.mv      a0, s0
  028bc:  ef00903f   jal       0x34b4                          ; -> _IQ24toF
  028c0:  2ac4       c.swsp    a0, 8(sp)
  028c2:  03a50187   lw        a0, -0x790(gp)                  ; g_shake_dx
  028c6:  ef00f03e   jal       0x34b4                          ; -> _IQ24toF
  028ca:  2ac6       c.swsp    a0, 0xc(sp)
  028cc:  03a5c186   lw        a0, -0x794(gp)                  ; g_shake_dy
  028d0:  ef00503e   jal       0x34b4                          ; -> _IQ24toF
  028d4:  b245       c.lwsp    a1, 0xc(sp)
  028d6:  2ac8       c.swsp    a0, 0x10(sp)
  028d8:  1245       c.lwsp    a0, 4(sp)
  028da:  ef104009   jal       0x396e                          ; -> __mulsf3
  028de:  c245       c.lwsp    a1, 0x10(sp)
  028e0:  2aca       c.swsp    a0, 0x14(sp)
  028e2:  2245       c.lwsp    a0, 8(sp)
  028e4:  ef10a008   jal       0x396e                          ; -> __mulsf3
  028e8:  aa85       c.mv      a1, a0
  028ea:  5245       c.lwsp    a0, 0x14(sp)
  028ec:  ef005047   jal       0x3560                          ; -> __addsf3
  028f0:  93050000   mv        a1, zero
  028f4:  2aca       c.swsp    a0, 0x14(sp)
  028f6:  ef00d07f   jal       0x38f2                          ; -> __lesf2
  028fa:  635d0506   bgez      a0, 0x2974                      ; -> 0x2974
  028fe:  d245       c.lwsp    a1, 0x14(sp)
  02900:  2e85       c.mv      a0, a1
  02902:  ef10c006   jal       0x396e                          ; -> __mulsf3
  02906:  9245       c.lwsp    a1, 4(sp)
  02908:  2aca       c.swsp    a0, 0x14(sp)
  0290a:  2e85       c.mv      a0, a1
  0290c:  ef102006   jal       0x396e                          ; -> __mulsf3
  02910:  a245       c.lwsp    a1, 8(sp)
  02912:  2ac2       c.swsp    a0, 4(sp)
  02914:  2e85       c.mv      a0, a1
  02916:  ef108005   jal       0x396e                          ; -> __mulsf3
  0291a:  aa85       c.mv      a1, a0
  0291c:  1245       c.lwsp    a0, 4(sp)
  0291e:  ef003044   jal       0x3560                          ; -> __addsf3
  02922:  83a5c181   lw        a1, -0x7e4(gp)                  ; g_f_0_6
  02926:  ef108004   jal       0x396e                          ; -> __mulsf3
  0292a:  b245       c.lwsp    a1, 0xc(sp)
  0292c:  2ac2       c.swsp    a0, 4(sp)
  0292e:  2e85       c.mv      a0, a1
  02930:  ef10e003   jal       0x396e                          ; -> __mulsf3
  02934:  c245       c.lwsp    a1, 0x10(sp)
  02936:  2ac4       c.swsp    a0, 8(sp)
  02938:  2e85       c.mv      a0, a1
  0293a:  ef104003   jal       0x396e                          ; -> __mulsf3
  0293e:  aa85       c.mv      a1, a0
  02940:  2245       c.lwsp    a0, 8(sp)
  02942:  ef00f041   jal       0x3560                          ; -> __addsf3
  02946:  aa85       c.mv      a1, a0
  02948:  1245       c.lwsp    a0, 4(sp)
  0294a:  ef104002   jal       0x396e                          ; -> __mulsf3
  0294e:  aa85       c.mv      a1, a0
  02950:  5245       c.lwsp    a0, 0x14(sp)
  02952:  ef005072   jal       0x3876                          ; -> __gesf2
  02956:  634f0500   bltz      a0, 0x2974                      ; -> 0x2974
  0295a:  83c64187   lbu       a3, -0x78c(gp)                  ; g_shake_count
  0295e:  8506       c.addi    a3, 1
  02960:  238ad186   sb        a3, -0x78c(gp)                  ; g_shake_count
  02964:  83a6818a   lw        a3, -0x758(gp)                  ; g_millis
  02968:  23a88187   sw        s8, -0x790(gp)                  ; g_shake_dx
  0296c:  23a68186   sw        s0, -0x794(gp)                  ; g_shake_dy
  02970:  23acd186   sw        a3, -0x788(gp)                  ; g_shake_last
  02974:  83c64187   lbu       a3, -0x78c(gp)                  ; g_shake_count
  02978:  1547       c.li      a4, 5
  0297a:  e373d79a   bgeu      a4,a3, 0x2320                   ; -> 0x2320
  0297e:  93066009   addi      a3, zero, 0x96
  02982:  23a2d188   sw        a3, -0x77c(gp)                  ; g_post_shake
  02986:  23ae0186   sw        zero, -0x784(gp)                ; g_shake_start
  0298a:  23a80186   sw        zero, -0x790(gp)                ; g_shake_dx
  0298e:  23ac0186   sw        zero, -0x788(gp)                ; g_shake_last
  02992:  238a0186   sb        zero, -0x78c(gp)                ; g_shake_count
  02996:  23a60186   sw        zero, -0x794(gp)                ; g_shake_dy
  0299a:  eff00fca   jal       0x1e3a                          ; -> next_mode
  0299e:  6ff0bf84   j         0x21e8                          ; -> 0x21e8

EXTI9_5_IRQHandler:
  029a2:  13050008   addi      a0, zero, 0x80
  029a6:  912e       c.jal     0x2cfa                          ; -> EXTI_GetITStatus
  029a8:  19c5       c.beqz    a0, 0x29b6                      ; -> 0x29b6
  029aa:  0547       c.li      a4, 1
  029ac:  13050008   addi      a0, zero, 0x80
  029b0:  a385e186   sb        a4, -0x795(gp)                  ; g_exti_flag
  029b4:  9526       c.jal     0x2d18                          ; -> EXTI_ClearITPendingBit
  029b6:  73002030   mret      

TIM2_IRQHandler:
  029ba:  8545       c.li      a1, 1
  029bc:  37050040   lui       a0, 0x40000                     ; 0x40000000 TIM2
  029c0:  ef007008   jal       0x3246                          ; -> TIM_GetITStatus
  029c4:  19c9       c.beqz    a0, 0x29da                      ; -> 0x29da
  029c6:  83a7818a   lw        a5, -0x758(gp)                  ; g_millis
  029ca:  8545       c.li      a1, 1
  029cc:  37050040   lui       a0, 0x40000                     ; 0x40000000 TIM2
  029d0:  8507       c.addi    a5, 1
  029d2:  23a4f18a   sw        a5, -0x758(gp)                  ; g_millis
  029d6:  ef005008   jal       0x325a                          ; -> TIM_ClearITPendingBit
  029da:  73002030   mret      

SystemInit:
  029de:  b7170240   lui       a5, 0x40021                     ; 0x40021000 RCC
  029e2:  9843       c.lw      a4, 0(a5)                       ; RCC+0x0
  029e4:  b706fff0   lui       a3, 0xf0ff0                     ; 0xF0FF0000
  029e8:  13671700   ori       a4, a4, 1
  029ec:  98c3       c.sw      a4, 0(a5)                       ; RCC+0x0
  029ee:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  029f0:  758f       c.and     a4, a3
  029f2:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  029f4:  9843       c.lw      a4, 0(a5)                       ; RCC+0x0
  029f6:  b706f7fe   lui       a3, 0xfef70                     ; 0xFEF70000
  029fa:  fd16       c.addi    a3, -1                          ; = 0xFEF6FFFF
  029fc:  758f       c.and     a4, a3
  029fe:  98c3       c.sw      a4, 0(a5)                       ; RCC+0x0
  02a00:  9843       c.lw      a4, 0(a5)                       ; RCC+0x0
  02a02:  b706fcff   lui       a3, 0xfffc0                     ; 0xFFFC0000
  02a06:  fd16       c.addi    a3, -1                          ; = 0xFFFBFFFF
  02a08:  758f       c.and     a4, a3
  02a0a:  98c3       c.sw      a4, 0(a5)                       ; RCC+0x0
  02a0c:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  02a0e:  b70601ff   lui       a3, 0xff010                     ; 0xFF010000
  02a12:  fd16       c.addi    a3, -1                          ; = 0xFF00FFFF
  02a14:  758f       c.and     a4, a3
  02a16:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  02a18:  37079f00   lui       a4, 0x9f0                       ; 0x009F0000
  02a1c:  98c7       c.sw      a4, 8(a5)                       ; RCC+0x8
  02a1e:  37470240   lui       a4, 0x40024                     ; 0x40024000
  02a22:  13070780   addi      a4, a4, -0x800                  ; = 0x40023800 EXTEN+0x0
  02a26:  1443       c.lw      a3, 0(a4)                       ; EXTEN+0x0
  02a28:  93e60601   ori       a3, a3, 0x10
  02a2c:  14c3       c.sw      a3, 0(a4)                       ; EXTEN+0x0
  02a2e:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  02a30:  b706c1ff   lui       a3, 0xffc10                     ; 0xFFC10000
  02a34:  fd16       c.addi    a3, -1                          ; = 0xFFC0FFFF
  02a36:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  02a38:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  02a3a:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  02a3c:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  02a3e:  13670740   ori       a4, a4, 0x400
  02a42:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  02a44:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  02a46:  758f       c.and     a4, a3
  02a48:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  02a4a:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  02a4c:  b7061c00   lui       a3, 0x1c0                       ; 0x001C0000
  02a50:  558f       c.or      a4, a3
  02a52:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  02a54:  9843       c.lw      a4, 0(a5)                       ; RCC+0x0
  02a56:  b7060001   lui       a3, 0x1000                      ; 0x01000000
  02a5a:  558f       c.or      a4, a3
  02a5c:  98c3       c.sw      a4, 0(a5)                       ; RCC+0x0
  02a5e:  9843       c.lw      a4, 0(a5)                       ; RCC+0x0
  02a60:  93166700   slli      a3, a4, 6
  02a64:  e3dd06fe   bgez      a3, 0x2a5e                      ; -> 0x2a5e
  02a68:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  02a6a:  b7160240   lui       a3, 0x40021                     ; 0x40021000 RCC
  02a6e:  719b       c.andi    a4, -4
  02a70:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  02a72:  d843       c.lw      a4, 4(a5)                       ; RCC+0x4
  02a74:  13672700   ori       a4, a4, 2
  02a78:  d8c3       c.sw      a4, 4(a5)                       ; RCC+0x4
  02a7a:  2147       c.li      a4, 8
  02a7c:  dc42       c.lw      a5, 4(a3)                       ; RCC+0x4
  02a7e:  b18b       c.andi    a5, 0xc
  02a80:  e39ee7fe   bne       a5,a4, 0x2a7c                   ; -> 0x2a7c
  02a84:  8280       c.jr      ra

SystemCoreClockUpdate:
  02a86:  37170240   lui       a4, 0x40021                     ; 0x40021000 RCC
  02a8a:  5443       c.lw      a3, 4(a4)                       ; RCC+0x4
  02a8c:  b7177a00   lui       a5, 0x7a1                       ; 0x007A1000
  02a90:  2146       c.li      a2, 8
  02a92:  b18a       c.andi    a3, 0xc
  02a94:  93870720   addi      a5, a5, 0x200                   ; = 0x007A1200
  02a98:  6396c604   bne       a3,a2, 0x2ae4                   ; -> 0x2ae4
  02a9c:  5c43       c.lw      a5, 4(a4)                       ; RCC+0x4
  02a9e:  5843       c.lw      a4, 4(a4)                       ; RCC+0x4
  02aa0:  c166       c.lui     a3, 0x10                        ; 0x00010000
  02aa2:  c983       c.srli    a5, 0x12
  02aa4:  bd8b       c.andi    a5, 0xf
  02aa6:  758f       c.and     a4, a3
  02aa8:  8907       c.addi    a5, 2
  02aaa:  c546       c.li      a3, 0x11
  02aac:  6393d700   bne       a5,a3, 0x2ab2                   ; -> 0x2ab2
  02ab0:  c947       c.li      a5, 0x12
  02ab2:  01ef       c.bnez    a4, 0x2aca                      ; -> 0x2aca
  02ab4:  37470240   lui       a4, 0x40024                     ; 0x40024000
  02ab8:  03270780   lw        a4, -0x800(a4)                  ; EXTEN+0x0
  02abc:  418b       c.andi    a4, 0x10
  02abe:  09cf       c.beqz    a4, 0x2ad8                      ; -> 0x2ad8
  02ac0:  37177a00   lui       a4, 0x7a1                       ; 0x007A1000
  02ac4:  13070720   addi      a4, a4, 0x200                   ; = 0x007A1200
  02ac8:  21a8       c.j       0x2ae0                          ; -> 0x2ae0
  02aca:  37170240   lui       a4, 0x40021                     ; 0x40021000 RCC
  02ace:  5843       c.lw      a4, 4(a4)                       ; RCC+0x4
  02ad0:  9316e700   slli      a3, a4, 0xe
  02ad4:  e3d606fe   bgez      a3, 0x2ac0                      ; -> 0x2ac0
  02ad8:  37173d00   lui       a4, 0x3d1                       ; 0x003D1000
  02adc:  13070790   addi      a4, a4, -0x700                  ; = 0x003D0900
  02ae0:  b387e702   mul       a5, a5, a4
  02ae4:  37170240   lui       a4, 0x40021                     ; 0x40021000 RCC
  02ae8:  5443       c.lw      a3, 4(a4)                       ; RCC+0x4
  02aea:  1567       c.lui     a4, 5                           ; 0x00005000
  02aec:  1307c789   addi      a4, a4, -0x764                  ; = 0x0000489C
  02af0:  9182       c.srli    a3, 4
  02af2:  bd8a       c.andi    a3, 0xf
  02af4:  3697       c.add     a4, a3
  02af6:  1823       xw.c.lbu  a4, 0x0(a4)
  02af8:  b3d7e700   srl       a5, a5, a4
  02afc:  23a4f180   sw        a5, -0x7f8(gp)                  ; g_SystemCoreClock
  02b00:  8280       c.jr      ra

Default_Handler:
  02b02:  01a0       c.j       0x2b02                          ; -> Default_Handler

handle_reset:
  02b04:  97e1ff1f   auipc     gp, 0x1fffe                     ; 0x20000B04 SRAM
  02b08:  9381c1d7   addi      gp, gp, -0x284                  ; = 0x200005FC SRAM+0x5FC
  02b0c:  17210020   auipc     sp, 0x20002                     ; 0x20004B0C SRAM
  02b10:  1301414f   addi      sp, sp, 0x4f4                   ; = 0x20005000
  02b14:  17350000   auipc     a0, 3                           ; 0x00005B14
  02b18:  130585e9   addi      a0, a0, -0x168                  ; = 0x000059AC
  02b1c:  97d5ff1f   auipc     a1, 0x1fffd                     ; 0x1FFFFB1C
  02b20:  9385454e   addi      a1, a1, 0x4e4                   ; = 0x20000000 g_cfg_hi
  02b24:  17d6ff1f   auipc     a2, 0x1fffd                     ; 0x1FFFFB24
  02b28:  13068659   addi      a2, a2, 0x598                   ; = 0x200000BC g_love_timer
  02b2c:  63fac500   bgeu      a1,a2, 0x2b40                   ; -> 0x2b40
  02b30:  83220500   lw        t0, 0(a0)
  02b34:  23a05500   sw        t0, 0(a1)                       ; g_cfg_hi
  02b38:  1105       c.addi    a0, 4                           ; = 0x000059B0
  02b3a:  9105       c.addi    a1, 4                           ; = 0x20000004 SRAM+0x4
  02b3c:  e3eac5fe   bltu      a1,a2, 0x2b30                   ; -> 0x2b30
  02b40:  1385c183   addi      a0, gp, -0x7c4                  ; = 0x200000BC g_love_timer
  02b44:  97150020   auipc     a1, 0x20001                     ; 0x20003B44 SRAM
  02b48:  9385c51e   addi      a1, a1, 0x1ec                   ; = 0x20003D30 SRAM+0x3D30
  02b4c:  6377b500   bgeu      a0,a1, 0x2b5a                   ; -> 0x2b5a
  02b50:  23200500   sw        zero, 0(a0)                     ; g_love_timer
  02b54:  1105       c.addi    a0, 4                           ; = 0x200000C0 g_love_letter
  02b56:  e36db5fe   bltu      a0,a1, 0x2b50                   ; -> 0x2b50
  02b5a:  fd42       c.li      t0, 0x1f
  02b5c:  739002bc   csrw      3008, t0
  02b60:  8d42       c.li      t0, 3
  02b62:  73904280   csrw      2052, t0
  02b66:  93028008   addi      t0, zero, 0x88
  02b6a:  73900230   csrw      mstatus, t0
  02b6e:  97d2ffff   auipc     t0, 0xffffd                     ; 0xFFFFFB6E
  02b72:  93826249   addi      t0, t0, 0x496                   ; = 0x00000004
  02b76:  93e23200   ori       t0, t0, 3
  02b7a:  73905230   csrw      mtvec, t0
  02b7e:  eff01fe6   jal       0x29de                          ; -> SystemInit
  02b82:  97f2ffff   auipc     t0, 0xfffff                     ; 0x00001B82
  02b86:  93826251   addi      t0, t0, 0x516                   ; = 0x00002098 &main
  02b8a:  73901234   csrw      mepc, t0
  02b8e:  73002030   mret      

DMA_DeInit:
  02b92:  1c41       c.lw      a5, 0(a0)
  02b94:  4167       c.lui     a4, 0x10                        ; 0x00010000
  02b96:  7917       c.addi    a4, -2                          ; = 0x0000FFFE
  02b98:  f98f       c.and     a5, a4
  02b9a:  1cc1       c.sw      a5, 0(a0)
  02b9c:  23200500   sw        zero, 0(a0)
  02ba0:  23220500   sw        zero, 4(a0)
  02ba4:  23240500   sw        zero, 8(a0)
  02ba8:  b7070240   lui       a5, 0x40020                     ; 0x40020000 DMA1
  02bac:  23260500   sw        zero, 0xc(a0)
  02bb0:  13878700   addi      a4, a5, 8                       ; = 0x40020008 DMA1+0x8
  02bb4:  6316e500   bne       a0,a4, 0x2bc0                   ; -> 0x2bc0
  02bb8:  d843       c.lw      a4, 4(a5)                       ; DMA1+0x4
  02bba:  1367f700   ori       a4, a4, 0xf
  02bbe:  09a8       c.j       0x2bd0                          ; -> 0x2bd0
  02bc0:  37070240   lui       a4, 0x40020                     ; 0x40020000 DMA1
  02bc4:  7107       c.addi    a4, 0x1c                        ; = 0x4002001C DMA1+0x1C
  02bc6:  6317e500   bne       a0,a4, 0x2bd4                   ; -> 0x2bd4
  02bca:  d843       c.lw      a4, 4(a5)
  02bcc:  1367070f   ori       a4, a4, 0xf0
  02bd0:  d8c3       c.sw      a4, 4(a5)
  02bd2:  8280       c.jr      ra
  02bd4:  37070240   lui       a4, 0x40020                     ; 0x40020000 DMA1
  02bd8:  13070703   addi      a4, a4, 0x30                    ; = 0x40020030 DMA1+0x30
  02bdc:  6318e500   bne       a0,a4, 0x2bec                   ; -> 0x2bec
  02be0:  d843       c.lw      a4, 4(a5)
  02be2:  8566       c.lui     a3, 1                           ; 0x00001000
  02be4:  938606f0   addi      a3, a3, -0x100                  ; = 0x00000F00
  02be8:  558f       c.or      a4, a3
  02bea:  ddb7       c.j       0x2bd0                          ; -> 0x2bd0
  02bec:  37070240   lui       a4, 0x40020                     ; 0x40020000 DMA1
  02bf0:  13074704   addi      a4, a4, 0x44                    ; = 0x40020044 DMA1+0x44
  02bf4:  6315e500   bne       a0,a4, 0x2bfe                   ; -> 0x2bfe
  02bf8:  d843       c.lw      a4, 4(a5)
  02bfa:  bd66       c.lui     a3, 0xf                         ; 0x0000F000
  02bfc:  f5b7       c.j       0x2be8                          ; -> 0x2be8
  02bfe:  37070240   lui       a4, 0x40020                     ; 0x40020000 DMA1
  02c02:  13078705   addi      a4, a4, 0x58                    ; = 0x40020058 DMA1+0x58
  02c06:  6316e500   bne       a0,a4, 0x2c12                   ; -> 0x2c12
  02c0a:  d843       c.lw      a4, 4(a5)
  02c0c:  b7060f00   lui       a3, 0xf0                        ; 0x000F0000
  02c10:  e1bf       c.j       0x2be8                          ; -> 0x2be8
  02c12:  37070240   lui       a4, 0x40020                     ; 0x40020000 DMA1
  02c16:  1307c706   addi      a4, a4, 0x6c                    ; = 0x4002006C DMA1+0x6C
  02c1a:  6316e500   bne       a0,a4, 0x2c26                   ; -> 0x2c26
  02c1e:  d843       c.lw      a4, 4(a5)
  02c20:  b706f000   lui       a3, 0xf00                       ; 0x00F00000
  02c24:  d1b7       c.j       0x2be8                          ; -> 0x2be8
  02c26:  37070240   lui       a4, 0x40020                     ; 0x40020000 DMA1
  02c2a:  13070708   addi      a4, a4, 0x80                    ; = 0x40020080 DMA1+0x80
  02c2e:  6316e500   bne       a0,a4, 0x2c3a                   ; -> 0x2c3a
  02c32:  d843       c.lw      a4, 4(a5)
  02c34:  b706000f   lui       a3, 0xf000                      ; 0x0F000000
  02c38:  45bf       c.j       0x2be8                          ; -> 0x2be8
  02c3a:  37070240   lui       a4, 0x40020                     ; 0x40020000 DMA1
  02c3e:  13074709   addi      a4, a4, 0x94                    ; = 0x40020094 DMA1+0x94
  02c42:  e30be5f6   beq       a0,a4, 0x2bb8                   ; -> 0x2bb8
  02c46:  8280       c.jr      ra

DMA_Init:
  02c48:  1841       c.lw      a4, 0(a0)
  02c4a:  e177       c.lui     a5, 0xffff8                     ; 0xFFFF8000
  02c4c:  bd07       c.addi    a5, 0xf                         ; = 0xFFFF800F
  02c4e:  9451       c.lw      a3, 0x20(a1)
  02c50:  7d8f       c.and     a4, a5
  02c52:  9c45       c.lw      a5, 8(a1)
  02c54:  d58f       c.or      a5, a3
  02c56:  9449       c.lw      a3, 0x10(a1)
  02c58:  d58f       c.or      a5, a3
  02c5a:  d449       c.lw      a3, 0x14(a1)
  02c5c:  d58f       c.or      a5, a3
  02c5e:  944d       c.lw      a3, 0x18(a1)
  02c60:  d58f       c.or      a5, a3
  02c62:  d44d       c.lw      a3, 0x1c(a1)
  02c64:  d58f       c.or      a5, a3
  02c66:  d451       c.lw      a3, 0x24(a1)
  02c68:  d58f       c.or      a5, a3
  02c6a:  9455       c.lw      a3, 0x28(a1)
  02c6c:  d58f       c.or      a5, a3
  02c6e:  d98f       c.or      a5, a4
  02c70:  1cc1       c.sw      a5, 0(a0)
  02c72:  dc45       c.lw      a5, 0xc(a1)
  02c74:  5cc1       c.sw      a5, 4(a0)
  02c76:  9c41       c.lw      a5, 0(a1)
  02c78:  1cc5       c.sw      a5, 8(a0)
  02c7a:  dc41       c.lw      a5, 4(a1)
  02c7c:  5cc5       c.sw      a5, 0xc(a0)
  02c7e:  8280       c.jr      ra

DMA_Cmd:
  02c80:  1c41       c.lw      a5, 0(a0)
  02c82:  89c5       c.beqz    a1, 0x2c8c                      ; -> 0x2c8c
  02c84:  93e71700   ori       a5, a5, 1
  02c88:  1cc1       c.sw      a5, 0(a0)
  02c8a:  8280       c.jr      ra
  02c8c:  4167       c.lui     a4, 0x10                        ; 0x00010000
  02c8e:  7917       c.addi    a4, -2                          ; = 0x0000FFFE
  02c90:  f98f       c.and     a5, a4
  02c92:  ddbf       c.j       0x2c88                          ; -> 0x2c88

DMA_ClearFlag?:
  02c94:  4cc1       c.sw      a1, 4(a0)
  02c96:  8280       c.jr      ra

EXTI_Init:
  02c98:  5841       c.lw      a4, 4(a0)
  02c9a:  0c41       c.lw      a1, 0(a0)
  02c9c:  5045       c.lw      a2, 0xc(a0)
  02c9e:  b7070140   lui       a5, 0x40010                     ; 0x40010000 AFIO
  02ca2:  93870740   addi      a5, a5, 0x400                   ; = 0x40010400 EXTI+0x0
  02ca6:  3e97       c.add     a4, a5
  02ca8:  93c6f5ff   not       a3, a1
  02cac:  39c2       c.beqz    a2, 0x2cf2                      ; -> 0x2cf2
  02cae:  9043       c.lw      a2, 0(a5)                       ; EXTI+0x0
  02cb0:  758e       c.and     a2, a3
  02cb2:  90c3       c.sw      a2, 0(a5)                       ; EXTI+0x0
  02cb4:  d043       c.lw      a2, 4(a5)                       ; EXTI+0x4
  02cb6:  f18e       c.and     a3, a2
  02cb8:  d4c3       c.sw      a3, 4(a5)                       ; EXTI+0x4
  02cba:  1443       c.lw      a3, 0(a4)
  02cbc:  cd8e       c.or      a3, a1
  02cbe:  14c3       c.sw      a3, 0(a4)
  02cc0:  1841       c.lw      a4, 0(a0)
  02cc2:  9047       c.lw      a2, 8(a5)                       ; EXTI+0x8
  02cc4:  9346f7ff   not       a3, a4
  02cc8:  758e       c.and     a2, a3
  02cca:  90c7       c.sw      a2, 8(a5)                       ; EXTI+0x8
  02ccc:  d047       c.lw      a2, 0xc(a5)                     ; EXTI+0xC
  02cce:  f18e       c.and     a3, a2
  02cd0:  d4c7       c.sw      a3, 0xc(a5)                     ; EXTI+0xC
  02cd2:  1445       c.lw      a3, 8(a0)
  02cd4:  4146       c.li      a2, 0x10
  02cd6:  6399c600   bne       a3,a2, 0x2ce8                   ; -> 0x2ce8
  02cda:  9447       c.lw      a3, 8(a5)                       ; EXTI+0x8
  02cdc:  d98e       c.or      a3, a4
  02cde:  94c7       c.sw      a3, 8(a5)                       ; EXTI+0x8
  02ce0:  d447       c.lw      a3, 0xc(a5)                     ; EXTI+0xC
  02ce2:  558f       c.or      a4, a3
  02ce4:  d8c7       c.sw      a4, 0xc(a5)                     ; EXTI+0xC
  02ce6:  8280       c.jr      ra
  02ce8:  b697       c.add     a5, a3
  02cea:  9443       c.lw      a3, 0(a5)
  02cec:  558f       c.or      a4, a3
  02cee:  98c3       c.sw      a4, 0(a5)
  02cf0:  8280       c.jr      ra
  02cf2:  1c43       c.lw      a5, 0(a4)
  02cf4:  f58f       c.and     a5, a3
  02cf6:  1cc3       c.sw      a5, 0(a4)
  02cf8:  8280       c.jr      ra

EXTI_GetITStatus:
  02cfa:  b7070140   lui       a5, 0x40010                     ; 0x40010000 AFIO
  02cfe:  93870740   addi      a5, a5, 0x400                   ; = 0x40010400 EXTI+0x0
  02d02:  9843       c.lw      a4, 0(a5)                       ; EXTI+0x0
  02d04:  dc4b       c.lw      a5, 0x14(a5)                    ; EXTI+0x14
  02d06:  698f       c.and     a4, a0
  02d08:  e98f       c.and     a5, a0
  02d0a:  3337e000   snez      a4, a4
  02d0e:  b337f000   snez      a5, a5
  02d12:  3375f700   and       a0, a4, a5
  02d16:  8280       c.jr      ra

EXTI_ClearITPendingBit:
  02d18:  b7070140   lui       a5, 0x40010                     ; 0x40010000 AFIO
  02d1c:  93870740   addi      a5, a5, 0x400                   ; = 0x40010400 EXTI+0x0
  02d20:  c8cb       c.sw      a0, 0x14(a5)                    ; EXTI+0x14
  02d22:  8280       c.jr      ra

FLASH_Unlock:
  02d24:  b7076745   lui       a5, 0x45670                     ; 0x45670000
  02d28:  37270240   lui       a4, 0x40022                     ; 0x40022000 FLASH
  02d2c:  93873712   addi      a5, a5, 0x123                   ; = 0x45670123
  02d30:  5cc3       c.sw      a5, 4(a4)                       ; FLASH+0x4
  02d32:  b797efcd   lui       a5, 0xcdef9                     ; 0xCDEF9000
  02d36:  9387b79a   addi      a5, a5, -0x655                  ; = 0xCDEF89AB
  02d3a:  5cc3       c.sw      a5, 4(a4)                       ; FLASH+0x4
  02d3c:  8280       c.jr      ra

FLASH_Lock:
  02d3e:  37270240   lui       a4, 0x40022                     ; 0x40022000 FLASH
  02d42:  1c4b       c.lw      a5, 0x10(a4)                    ; FLASH+0x10
  02d44:  93e70708   ori       a5, a5, 0x80
  02d48:  1ccb       c.sw      a5, 0x10(a4)                    ; FLASH+0x10
  02d4a:  8280       c.jr      ra

FLASH_ClearFlag:
  02d4c:  b7270240   lui       a5, 0x40022                     ; 0x40022000 FLASH
  02d50:  c8c7       c.sw      a0, 0xc(a5)                     ; FLASH+0xC
  02d52:  8280       c.jr      ra

FLASH_GetStatus:
  02d54:  b7270240   lui       a5, 0x40022                     ; 0x40022000 FLASH
  02d58:  c847       c.lw      a0, 0xc(a5)                     ; FLASH+0xC
  02d5a:  0589       c.andi    a0, 1
  02d5c:  11e5       c.bnez    a0, 0x2d68                      ; -> 0x2d68
  02d5e:  c847       c.lw      a0, 0xc(a5)                     ; FLASH+0xC
  02d60:  4189       c.andi    a0, 0x10
  02d62:  13351500   seqz      a0, a0
  02d66:  0d05       c.addi    a0, 3
  02d68:  8280       c.jr      ra

FLASH_WaitForLastOperation:
  02d6a:  efd2afbc   jal       t0, 0x134                       ; -> __riscv_save_2
  02d6e:  2a84       c.mv      s0, a0
  02d70:  8544       c.li      s1, 1
  02d72:  eff03ffe   jal       0x2d54                          ; -> FLASH_GetStatus
  02d76:  63199500   bne       a0,s1, 0x2d88                   ; -> 0x2d88
  02d7a:  19e0       c.bnez    s0, 0x2d80                      ; -> 0x2d80
  02d7c:  1545       c.li      a0, 5
  02d7e:  31a0       c.j       0x2d8a                          ; -> 0x2d8a
  02d80:  eff05ffd   jal       0x2d54                          ; -> FLASH_GetStatus
  02d84:  7d14       c.addi    s0, -1
  02d86:  c5bf       c.j       0x2d76                          ; -> 0x2d76
  02d88:  75d8       c.beqz    s0, 0x2d7c                      ; -> 0x2d7c
  02d8a:  6fd02fbd   j         0x15c                           ; -> 0x15c

FLASH_ErasePage:
  02d8e:  efd26fba   jal       t0, 0x134                       ; -> __riscv_save_2
  02d92:  aa84       c.mv      s1, a0
  02d94:  37051300   lui       a0, 0x130                       ; 0x00130000
  02d98:  eff03ffd   jal       0x2d6a                          ; -> FLASH_WaitForLastOperation
  02d9c:  9147       c.li      a5, 4
  02d9e:  6314f502   bne       a0,a5, 0x2dc6                   ; -> 0x2dc6
  02da2:  37240240   lui       s0, 0x40022                     ; 0x40022000 FLASH
  02da6:  1c48       c.lw      a5, 0x10(s0)                    ; FLASH+0x10
  02da8:  37051300   lui       a0, 0x130                       ; 0x00130000
  02dac:  93e72700   ori       a5, a5, 2
  02db0:  1cc8       c.sw      a5, 0x10(s0)                    ; FLASH+0x10
  02db2:  44c8       c.sw      s1, 0x14(s0)                    ; FLASH+0x14
  02db4:  1c48       c.lw      a5, 0x10(s0)                    ; FLASH+0x10
  02db6:  93e70704   ori       a5, a5, 0x40
  02dba:  1cc8       c.sw      a5, 0x10(s0)                    ; FLASH+0x10
  02dbc:  eff0fffa   jal       0x2d6a                          ; -> FLASH_WaitForLastOperation
  02dc0:  1c48       c.lw      a5, 0x10(s0)                    ; FLASH+0x10
  02dc2:  f59b       c.andi    a5, -3
  02dc4:  1cc8       c.sw      a5, 0x10(s0)                    ; FLASH+0x10
  02dc6:  6fd06fb9   j         0x15c                           ; -> 0x15c

FLASH_ProgramWord:
  02dca:  efd2efb4   jal       t0, 0x118                       ; -> __riscv_save_4
  02dce:  4111       c.addi    sp, -0x10
  02dd0:  aa84       c.mv      s1, a0
  02dd2:  1565       c.lui     a0, 5                           ; 0x00005000
  02dd4:  2e89       c.mv      s2, a1
  02dd6:  02c6       c.swsp    zero, 0xc(sp)
  02dd8:  9149       c.li      s3, 4
  02dda:  eff01ff9   jal       0x2d6a                          ; -> FLASH_WaitForLastOperation
  02dde:  631c3503   bne       a0,s3, 0x2e16                   ; -> 0x2e16
  02de2:  37240240   lui       s0, 0x40022                     ; 0x40022000 FLASH
  02de6:  1c48       c.lw      a5, 0x10(s0)                    ; FLASH+0x10
  02de8:  1565       c.lui     a0, 5                           ; 0x00005000
  02dea:  93e71700   ori       a5, a5, 1
  02dee:  1cc8       c.sw      a5, 0x10(s0)                    ; FLASH+0x10
  02df0:  23902401   sh        s2, 0(s1)
  02df4:  eff07ff7   jal       0x2d6a                          ; -> FLASH_WaitForLastOperation
  02df8:  631c3501   bne       a0,s3, 0x2e10                   ; -> 0x2e10
  02dfc:  8904       c.addi    s1, 2
  02dfe:  26c6       c.swsp    s1, 0xc(sp)
  02e00:  b247       c.lwsp    a5, 0xc(sp)
  02e02:  13590901   srli      s2, s2, 0x10
  02e06:  1565       c.lui     a0, 5                           ; 0x00005000
  02e08:  23902701   sh        s2, 0(a5)
  02e0c:  eff0fff5   jal       0x2d6a                          ; -> FLASH_WaitForLastOperation
  02e10:  1c48       c.lw      a5, 0x10(s0)                    ; FLASH+0x10
  02e12:  f99b       c.andi    a5, -2
  02e14:  1cc8       c.sw      a5, 0x10(s0)                    ; FLASH+0x10
  02e16:  4101       c.addi    sp, 0x10
  02e18:  6fd08fb3   j         0x150                           ; -> 0x150

GPIO_Init:
  02e1c:  9c45       c.lw      a5, 8(a1)
  02e1e:  13f70701   andi      a4, a5, 0x10
  02e22:  13f8f700   andi      a6, a5, 0xf
  02e26:  01c7       c.beqz    a4, 0x2e2e                      ; -> 0x2e2e
  02e28:  d841       c.lw      a4, 4(a1)
  02e2a:  3368e800   or        a6, a6, a4
  02e2e:  37270240   lui       a4, 0x40022                     ; 0x40022000 FLASH
  02e32:  145b       c.lw      a3, 0x30(a4)                    ; FLASH+0x30
  02e34:  37170140   lui       a4, 0x40011                     ; 0x40011000 GPIOC
  02e38:  13d68601   srli      a2, a3, 0x18
  02e3c:  3d8a       c.andi    a2, 0xf
  02e3e:  45ea       c.bnez    a2, 0x2eee                      ; -> 0x2eee
  02e40:  0546       c.li      a2, 1
  02e42:  2388c18a   sb        a2, -0x750(gp)                  ; SRAM+0x130
  02e46:  6315e500   bne       a0,a4, 0x2e50                   ; -> 0x2e50
  02e4a:  9a21       xw.c.lhu  a4, 0x0(a1)
  02e4c:  3583       c.srli    a4, 0xd
  02e4e:  9aa1       xw.c.sh   a4, 0x0(a1)
  02e50:  8e21       xw.c.lhu  a1, 0x0(a1)
  02e52:  13f7f50f   andi      a4, a1, 0xff
  02e56:  39c3       c.beqz    a4, 0x2e9c                      ; -> 0x2e9c
  02e58:  1841       c.lw      a4, 0(a0)
  02e5a:  8146       c.li      a3, 0
  02e5c:  854e       c.li      t4, 1
  02e5e:  3d4f       c.li      t5, 0xf
  02e60:  930f8002   addi      t6, zero, 0x28
  02e64:  93028004   addi      t0, zero, 0x48
  02e68:  214e       c.li      t3, 8
  02e6a:  3396de00   sll       a2, t4, a3
  02e6e:  b3f8c500   and       a7, a1, a2
  02e72:  63111603   bne       a2,a7, 0x2e94                   ; -> 0x2e94
  02e76:  93982600   slli      a7, a3, 2
  02e7a:  33131f01   sll       t1, t5, a7
  02e7e:  1343f3ff   not       t1, t1
  02e82:  3377e300   and       a4, t1, a4
  02e86:  b3181801   sll       a7, a6, a7
  02e8a:  33e7e800   or        a4, a7, a4
  02e8e:  6396f707   bne       a5,t6, 0x2efa                   ; -> 0x2efa
  02e92:  50c9       c.sw      a2, 0x14(a0)
  02e94:  8506       c.addi    a3, 1
  02e96:  e39ac6fd   bne       a3,t3, 0x2e6a                   ; -> 0x2e6a
  02e9a:  18c1       c.sw      a4, 0(a0)
  02e9c:  1307f00f   addi      a4, zero, 0xff
  02ea0:  6376b704   bgeu      a4,a1, 0x2eec                   ; -> 0x2eec
  02ea4:  5441       c.lw      a3, 4(a0)
  02ea6:  0146       c.li      a2, 0
  02ea8:  854e       c.li      t4, 1
  02eaa:  3d4f       c.li      t5, 0xf
  02eac:  930f8002   addi      t6, zero, 0x28
  02eb0:  93028004   addi      t0, zero, 0x48
  02eb4:  214e       c.li      t3, 8
  02eb6:  13078600   addi      a4, a2, 8
  02eba:  3397ee00   sll       a4, t4, a4
  02ebe:  b3f8e500   and       a7, a1, a4
  02ec2:  63111703   bne       a4,a7, 0x2ee4                   ; -> 0x2ee4
  02ec6:  93182600   slli      a7, a2, 2
  02eca:  33131f01   sll       t1, t5, a7
  02ece:  1343f3ff   not       t1, t1
  02ed2:  b376d300   and       a3, t1, a3
  02ed6:  b3181801   sll       a7, a6, a7
  02eda:  b3e6d800   or        a3, a7, a3
  02ede:  6392f703   bne       a5,t6, 0x2f02                   ; -> 0x2f02
  02ee2:  58c9       c.sw      a4, 0x14(a0)
  02ee4:  0506       c.addi    a2, 1
  02ee6:  e318c6fd   bne       a2,t3, 0x2eb6                   ; -> 0x2eb6
  02eea:  54c1       c.sw      a3, 4(a0)
  02eec:  8280       c.jr      ra
  02eee:  e311e5f6   bne       a0,a4, 0x2e50                   ; -> 0x2e50
  02ef2:  03c7018b   lbu       a4, -0x750(gp)                  ; SRAM+0x130
  02ef6:  29df       c.beqz    a4, 0x2e50                      ; -> 0x2e50
  02ef8:  89bf       c.j       0x2e4a                          ; -> 0x2e4a
  02efa:  e39d57f8   bne       a5,t0, 0x2e94                   ; -> 0x2e94
  02efe:  10c9       c.sw      a2, 0x10(a0)
  02f00:  51bf       c.j       0x2e94                          ; -> 0x2e94
  02f02:  e39157fe   bne       a5,t0, 0x2ee4                   ; -> 0x2ee4
  02f06:  18c9       c.sw      a4, 0x10(a0)
  02f08:  f1bf       c.j       0x2ee4                          ; -> 0x2ee4

GPIO_PinRemapConfig:
  02f0a:  b7070140   lui       a5, 0x40010                     ; 0x40010000 AFIO
  02f0e:  635d0502   bgez      a0, 0x2f48                      ; -> 0x2f48
  02f12:  dc4f       c.lw      a5, 0x1c(a5)                    ; AFIO+0x1C
  02f14:  93560501   srli      a3, a0, 0x10
  02f18:  13160501   slli      a2, a0, 0x10
  02f1c:  37073000   lui       a4, 0x300                       ; 0x00300000
  02f20:  bd8a       c.andi    a3, 0xf
  02f22:  4182       c.srli    a2, 0x10
  02f24:  3378e500   and       a6, a0, a4
  02f28:  635c0504   bgez      a0, 0x2f80                      ; -> 0x2f80
  02f2c:  631ee802   bne       a6,a4, 0x2f68                   ; -> 0x2f68
  02f30:  c106       c.addi    a3, 0x10
  02f32:  0d47       c.li      a4, 3
  02f34:  3317d700   sll       a4, a4, a3
  02f38:  1347f7ff   not       a4, a4
  02f3c:  f98f       c.and     a5, a4
  02f3e:  b9ed       c.bnez    a1, 0x2f9c                      ; -> 0x2f9c
  02f40:  37070140   lui       a4, 0x40010                     ; 0x40010000 AFIO
  02f44:  5ccf       c.sw      a5, 0x1c(a4)                    ; AFIO+0x1C
  02f46:  8280       c.jr      ra
  02f48:  37270240   lui       a4, 0x40022                     ; 0x40022000 FLASH
  02f4c:  185b       c.lw      a4, 0x30(a4)                    ; FLASH+0x30
  02f4e:  dc43       c.lw      a5, 4(a5)
  02f50:  93568701   srli      a3, a4, 0x18
  02f54:  bd8a       c.andi    a3, 0xf
  02f56:  ddfe       c.bnez    a3, 0x2f14                      ; -> 0x2f14
  02f58:  13d71700   srli      a4, a5, 1
  02f5c:  f976       c.lui     a3, 0xffffe                     ; 0xFFFFE000
  02f5e:  ce07       c.slli    a5, 0x13
  02f60:  758f       c.and     a4, a3
  02f62:  cd83       c.srli    a5, 0x13
  02f64:  d98f       c.or      a5, a4
  02f66:  7db7       c.j       0x2f14                          ; -> 0x2f14
  02f68:  1317b500   slli      a4, a0, 0xb
  02f6c:  e34307fc   bltz      a4, 0x2f32                      ; -> 0x2f32
  02f70:  13575501   srli      a4, a0, 0x15
  02f74:  1377f73f   andi      a4, a4, 0x3ff
  02f78:  1207       c.slli    a4, 4
  02f7a:  3317e600   sll       a4, a2, a4
  02f7e:  6dbf       c.j       0x2f38                          ; -> 0x2f38
  02f80:  631ce802   bne       a6,a4, 0x2fb8                   ; -> 0x2fb8
  02f84:  37080140   lui       a6, 0x40010                     ; 0x40010000 AFIO
  02f88:  83264800   lw        a3, 4(a6)                       ; AFIO+0x4
  02f8c:  370700f1   lui       a4, 0xf1000                     ; 0xF1000000
  02f90:  7d17       c.addi    a4, -1                          ; = 0xF0FFFFFF
  02f92:  f98f       c.and     a5, a4
  02f94:  758f       c.and     a4, a3
  02f96:  2322e800   sw        a4, 4(a6)                       ; AFIO+0x4
  02f9a:  99c9       c.beqz    a1, 0x2fb0                      ; -> 0x2fb0
  02f9c:  13575501   srli      a4, a0, 0x15
  02fa0:  1377f73f   andi      a4, a4, 0x3ff
  02fa4:  1207       c.slli    a4, 4
  02fa6:  3317e600   sll       a4, a2, a4
  02faa:  d98f       c.or      a5, a4
  02fac:  e34a05f8   bltz      a0, 0x2f40                      ; -> 0x2f40
  02fb0:  37070140   lui       a4, 0x40010                     ; 0x40010000 AFIO
  02fb4:  5cc3       c.sw      a5, 4(a4)                       ; AFIO+0x4
  02fb6:  8280       c.jr      ra
  02fb8:  1317b500   slli      a4, a0, 0xb
  02fbc:  635c0700   bgez      a4, 0x2fd4                      ; -> 0x2fd4
  02fc0:  0d47       c.li      a4, 3
  02fc2:  3317d700   sll       a4, a4, a3
  02fc6:  1347f7ff   not       a4, a4
  02fca:  7d8f       c.and     a4, a5
  02fcc:  b707000f   lui       a5, 0xf000                      ; 0x0F000000
  02fd0:  d98f       c.or      a5, a4
  02fd2:  e1b7       c.j       0x2f9a                          ; -> 0x2f9a
  02fd4:  13575501   srli      a4, a0, 0x15
  02fd8:  1207       c.slli    a4, 4
  02fda:  3317e600   sll       a4, a2, a4
  02fde:  e5b7       c.j       0x2fc6                          ; -> 0x2fc6

GPIO_EXTILineConfig:
  02fe0:  13f73500   andi      a4, a1, 3
  02fe4:  b7070140   lui       a5, 0x40010                     ; 0x40010000 AFIO
  02fe8:  93f5c50f   andi      a1, a1, 0xfc
  02fec:  be95       c.add     a1, a5
  02fee:  9445       c.lw      a3, 8(a1)
  02ff0:  0a07       c.slli    a4, 2
  02ff2:  bd47       c.li      a5, 0xf
  02ff4:  b397e700   sll       a5, a5, a4
  02ff8:  93c7f7ff   not       a5, a5
  02ffc:  f58f       c.and     a5, a3
  02ffe:  9cc5       c.sw      a5, 8(a1)
  03000:  9c45       c.lw      a5, 8(a1)
  03002:  3315e500   sll       a0, a0, a4
  03006:  5d8d       c.or      a0, a5
  03008:  88c5       c.sw      a0, 8(a1)
  0300a:  8280       c.jr      ra

IWDG_ReloadCounter:
  0300c:  ad67       c.lui     a5, 0xb                         ; 0x0000B000
  0300e:  37370040   lui       a4, 0x40003                     ; 0x40003000 IWDG
  03012:  9387a7aa   addi      a5, a5, -0x556                  ; = 0x0000AAAA
  03016:  1cc3       c.sw      a5, 0(a4)                       ; IWDG+0x0
  03018:  8280       c.jr      ra

NVIC_PriorityGroupConfig:
  0301a:  23aaa18a   sw        a0, -0x74c(gp)                  ; g_nvic_prio_group
  0301e:  8280       c.jr      ra

NVIC_Init:
  03020:  83a6418b   lw        a3, -0x74c(gp)                  ; g_nvic_prio_group
  03024:  8547       c.li      a5, 1
  03026:  1821       xw.c.lbu  a4, 0x0(a0)
  03028:  639ef600   bne       a3,a5, 0x3044                   ; -> 0x3044
  0302c:  1c31       xw.c.lbu  a5, 0x1(a0)
  0302e:  639ad702   bne       a5,a3, 0x3062                   ; -> 0x3062
  03032:  3c21       xw.c.lbu  a5, 0x2(a0)
  03034:  b7e600e0   lui       a3, 0xe000e                     ; 0xE000E000 PFIC
  03038:  ba96       c.add     a3, a4
  0303a:  9607       c.slli    a5, 5
  0303c:  93e707f8   ori       a5, a5, -0x80
  03040:  2380f640   sb        a5, 0x400(a3)
  03044:  5041       c.lw      a2, 4(a0)
  03046:  8546       c.li      a3, 1
  03048:  93575700   srli      a5, a4, 5
  0304c:  b396e600   sll       a3, a3, a4
  03050:  37e700e0   lui       a4, 0xe000e                     ; 0xE000E000 PFIC
  03054:  05c2       c.beqz    a2, 0x3074                      ; -> 0x3074
  03056:  93870704   addi      a5, a5, 0x40
  0305a:  8a07       c.slli    a5, 2
  0305c:  3e97       c.add     a4, a5
  0305e:  14c3       c.sw      a3, 0(a4)
  03060:  8280       c.jr      ra
  03062:  edf3       c.bnez    a5, 0x3044                      ; -> 0x3044
  03064:  3421       xw.c.lbu  a3, 0x2(a0)
  03066:  b7e700e0   lui       a5, 0xe000e                     ; 0xE000E000 PFIC
  0306a:  ba97       c.add     a5, a4
  0306c:  9606       c.slli    a3, 5
  0306e:  2380d740   sb        a3, 0x400(a5)
  03072:  c9bf       c.j       0x3044                          ; -> 0x3044
  03074:  93870706   addi      a5, a5, 0x60
  03078:  8a07       c.slli    a5, 2
  0307a:  3e97       c.add     a4, a5
  0307c:  14c3       c.sw      a3, 0(a4)
  0307e:  0f100000   fence.i   
  03082:  8280       c.jr      ra

PWR_EnterSTOPMode:
  03084:  37770040   lui       a4, 0x40007                     ; 0x40007000 PWR
  03088:  1c43       c.lw      a5, 0(a4)                       ; PWR+0x0
  0308a:  f19b       c.andi    a5, -4
  0308c:  c98f       c.or      a5, a0
  0308e:  1cc3       c.sw      a5, 0(a4)                       ; PWR+0x0
  03090:  37f700e0   lui       a4, 0xe000f                     ; 0xE000F000 SysTick
  03094:  832707d1   lw        a5, -0x2f0(a4)
  03098:  93e74700   ori       a5, a5, 4
  0309c:  2328f7d0   sw        a5, -0x2f0(a4)
  030a0:  8547       c.li      a5, 1
  030a2:  6391f502   bne       a1,a5, 0x30c4                   ; -> 0x30c4
  030a6:  832707d1   lw        a5, -0x2f0(a4)
  030aa:  dd9b       c.andi    a5, -9
  030ac:  2328f7d0   sw        a5, -0x2f0(a4)
  030b0:  73005010   wfi       
  030b4:  37f700e0   lui       a4, 0xe000f                     ; 0xE000F000 SysTick
  030b8:  832707d1   lw        a5, -0x2f0(a4)
  030bc:  ed9b       c.andi    a5, -5
  030be:  2328f7d0   sw        a5, -0x2f0(a4)
  030c2:  8280       c.jr      ra
  030c4:  b7f700e0   lui       a5, 0xe000f                     ; 0xE000F000 SysTick
  030c8:  938707d0   addi      a5, a5, -0x300                  ; = 0xE000ED00
  030cc:  944b       c.lw      a3, 0x10(a5)
  030ce:  93e60602   ori       a3, a3, 0x20
  030d2:  94cb       c.sw      a3, 0x10(a5)
  030d4:  944b       c.lw      a3, 0x10(a5)
  030d6:  93f6f6fd   andi      a3, a3, -0x21
  030da:  93e68600   ori       a3, a3, 8
  030de:  94cb       c.sw      a3, 0x10(a5)
  030e0:  73005010   wfi       
  030e4:  944b       c.lw      a3, 0x10(a5)
  030e6:  93f6f6fd   andi      a3, a3, -0x21
  030ea:  93e68600   ori       a3, a3, 8
  030ee:  94cb       c.sw      a3, 0x10(a5)
  030f0:  73005010   wfi       
  030f4:  b7470240   lui       a5, 0x40024                     ; 0x40024000
  030f8:  83a70780   lw        a5, -0x800(a5)                  ; EXTEN+0x0
  030fc:  93f70704   andi      a5, a5, 0x40
  03100:  d5db       c.beqz    a5, 0x30b4                      ; -> 0x30b4
  03102:  832707d1   lw        a5, -0x2f0(a4)
  03106:  93e70702   ori       a5, a5, 0x20
  0310a:  2328f7d0   sw        a5, -0x2f0(a4)
  0310e:  5db7       c.j       0x30b4                          ; -> 0x30b4

PWR_ClearFlag:
  03110:  b7770040   lui       a5, 0x40007                     ; 0x40007000 PWR
  03114:  9843       c.lw      a4, 0(a5)                       ; PWR+0x0
  03116:  0a05       c.slli    a0, 2
  03118:  598d       c.or      a0, a4
  0311a:  88c3       c.sw      a0, 0(a5)                       ; PWR+0x0
  0311c:  8280       c.jr      ra

RCC_AHBPeriphClockCmd:
  0311e:  b7170240   lui       a5, 0x40021                     ; 0x40021000 RCC
  03122:  d84b       c.lw      a4, 0x14(a5)                    ; RCC+0x14
  03124:  81c5       c.beqz    a1, 0x312c                      ; -> 0x312c
  03126:  498f       c.or      a4, a0
  03128:  d8cb       c.sw      a4, 0x14(a5)                    ; RCC+0x14
  0312a:  8280       c.jr      ra
  0312c:  1345f5ff   not       a0, a0
  03130:  798d       c.and     a0, a4
  03132:  c8cb       c.sw      a0, 0x14(a5)
  03134:  8280       c.jr      ra

RCC_APB2PeriphClockCmd:
  03136:  b7170240   lui       a5, 0x40021                     ; 0x40021000 RCC
  0313a:  984f       c.lw      a4, 0x18(a5)                    ; RCC+0x18
  0313c:  81c5       c.beqz    a1, 0x3144                      ; -> 0x3144
  0313e:  498f       c.or      a4, a0
  03140:  98cf       c.sw      a4, 0x18(a5)                    ; RCC+0x18
  03142:  8280       c.jr      ra
  03144:  1345f5ff   not       a0, a0
  03148:  798d       c.and     a0, a4
  0314a:  88cf       c.sw      a0, 0x18(a5)
  0314c:  8280       c.jr      ra

RCC_APB1PeriphClockCmd:
  0314e:  b7170240   lui       a5, 0x40021                     ; 0x40021000 RCC
  03152:  d84f       c.lw      a4, 0x1c(a5)                    ; RCC+0x1C
  03154:  81c5       c.beqz    a1, 0x315c                      ; -> 0x315c
  03156:  498f       c.or      a4, a0
  03158:  d8cf       c.sw      a4, 0x1c(a5)                    ; RCC+0x1C
  0315a:  8280       c.jr      ra
  0315c:  1345f5ff   not       a0, a0
  03160:  798d       c.and     a0, a4
  03162:  c8cf       c.sw      a0, 0x1c(a5)
  03164:  8280       c.jr      ra

RCC_GetFlagStatus:
  03166:  13575500   srli      a4, a0, 5
  0316a:  8546       c.li      a3, 1
  0316c:  b7170240   lui       a5, 0x40021                     ; 0x40021000 RCC
  03170:  6317d700   bne       a4,a3, 0x317e                   ; -> 0x317e
  03174:  9c43       c.lw      a5, 0(a5)                       ; RCC+0x0
  03176:  33d5a700   srl       a0, a5, a0
  0317a:  0589       c.andi    a0, 1
  0317c:  8280       c.jr      ra
  0317e:  8946       c.li      a3, 2
  03180:  6314d700   bne       a4,a3, 0x3188                   ; -> 0x3188
  03184:  9c53       c.lw      a5, 0x20(a5)
  03186:  c5bf       c.j       0x3176                          ; -> 0x3176
  03188:  dc53       c.lw      a5, 0x24(a5)
  0318a:  f5b7       c.j       0x3176                          ; -> 0x3176

RCC_ClearFlag:
  0318c:  37170240   lui       a4, 0x40021                     ; 0x40021000 RCC
  03190:  5c53       c.lw      a5, 0x24(a4)                    ; RCC+0x24
  03192:  b7060001   lui       a3, 0x1000                      ; 0x01000000
  03196:  d58f       c.or      a5, a3
  03198:  5cd3       c.sw      a5, 0x24(a4)                    ; RCC+0x24
  0319a:  8280       c.jr      ra

TIM_TimeBaseInit:
  0319c:  37d7febf   lui       a4, 0xbffed                     ; 0xBFFED000
  031a0:  b70600c0   lui       a3, 0xc0000                     ; 0xC0000000
  031a4:  13070740   addi      a4, a4, 0x400                   ; = 0xBFFED400
  031a8:  aa96       c.add     a3, a0
  031aa:  2a97       c.add     a4, a0
  031ac:  13371700   seqz      a4, a4
  031b0:  93b61600   seqz      a3, a3
  031b4:  d98e       c.or      a3, a4
  031b6:  370700c0   lui       a4, 0xc0000                     ; 0xC0000000
  031ba:  130707c0   addi      a4, a4, -0x400                  ; = 0xBFFFFC00
  031be:  2a97       c.add     a4, a0
  031c0:  13371700   seqz      a4, a4
  031c4:  1e21       xw.c.lhu  a5, 0x0(a0)
  031c6:  558f       c.or      a4, a3
  031c8:  19e7       c.bnez    a4, 0x31d6                      ; -> 0x31d6
  031ca:  370700c0   lui       a4, 0xc0000                     ; 0xC0000000
  031ce:  13070780   addi      a4, a4, -0x800                  ; = 0xBFFFF800
  031d2:  2a97       c.add     a4, a0
  031d4:  09e7       c.bnez    a4, 0x31de                      ; -> 0x31de
  031d6:  ba21       xw.c.lhu  a4, 0x2(a1)
  031d8:  93f7f7f8   andi      a5, a5, -0x71
  031dc:  d98f       c.or      a5, a4
  031de:  fa21       xw.c.lhu  a4, 0x6(a1)
  031e0:  93f7f7cf   andi      a5, a5, -0x301
  031e4:  d98f       c.or      a5, a4
  031e6:  1ea1       xw.c.sh   a5, 0x0(a0)
  031e8:  de21       xw.c.lhu  a5, 0x4(a1)
  031ea:  5eb5       xw.c.sh   a5, 0x2c(a0)
  031ec:  9e21       xw.c.lhu  a5, 0x0(a1)
  031ee:  1eb5       xw.c.sh   a5, 0x28(a0)
  031f0:  b7370140   lui       a5, 0x40013                     ; 0x40013000 SPI1
  031f4:  938707c0   addi      a5, a5, -0x400                  ; = 0x40012C00 TIM1+0x0
  031f8:  6314f500   bne       a0,a5, 0x3200                   ; -> 0x3200
  031fc:  9c25       xw.c.lbu  a5, 0x8(a1)
  031fe:  1eb9       xw.c.sh   a5, 0x30(a0)
  03200:  8547       c.li      a5, 1
  03202:  5ea9       xw.c.sh   a5, 0x14(a0)
  03204:  8280       c.jr      ra

TIM_Cmd:
  03206:  1e21       xw.c.lhu  a5, 0x0(a0)
  03208:  89c5       c.beqz    a1, 0x3212                      ; -> 0x3212
  0320a:  93e71700   ori       a5, a5, 1
  0320e:  1ea1       xw.c.sh   a5, 0x0(a0)
  03210:  8280       c.jr      ra
  03212:  4167       c.lui     a4, 0x10                        ; 0x00010000
  03214:  7917       c.addi    a4, -2                          ; = 0x0000FFFE
  03216:  f98f       c.and     a5, a4
  03218:  ddbf       c.j       0x320e                          ; -> 0x320e

TIM_ITConfig:
  0321a:  5e25       xw.c.lhu  a5, 0xc(a0)
  0321c:  01c6       c.beqz    a2, 0x3224                      ; -> 0x3224
  0321e:  cd8f       c.or      a5, a1
  03220:  5ea5       xw.c.sh   a5, 0xc(a0)
  03222:  8280       c.jr      ra
  03224:  93c5f5ff   not       a1, a1
  03228:  ed8f       c.and     a5, a1
  0322a:  ddbf       c.j       0x3220                          ; -> 0x3220

TIM_DMACmd:
  0322c:  6ff0fffe   j         0x321a                          ; -> TIM_ITConfig

TIM_SetCounter:
  03230:  4eb1       xw.c.sh   a1, 0x24(a0)
  03232:  8280       c.jr      ra

TIM_SetCompare1:
  03234:  4eb9       xw.c.sh   a1, 0x34(a0)
  03236:  8280       c.jr      ra

TIM_SetCompare2:
  03238:  0ebd       xw.c.sh   a1, 0x38(a0)
  0323a:  8280       c.jr      ra

TIM_SetCompare3:
  0323c:  4ebd       xw.c.sh   a1, 0x3c(a0)
  0323e:  8280       c.jr      ra

TIM_SetCompare4:
  03240:  2310b504   sh        a1, 0x40(a0)
  03244:  8280       c.jr      ra

TIM_GetITStatus:
  03246:  1e29       xw.c.lhu  a5, 0x10(a0)
  03248:  4a25       xw.c.lhu  a0, 0xc(a0)
  0324a:  ed8f       c.and     a5, a1
  0324c:  6d8d       c.and     a0, a1
  0324e:  b337f000   snez      a5, a5
  03252:  3335a000   snez      a0, a0
  03256:  7d8d       c.and     a0, a5
  03258:  8280       c.jr      ra

TIM_ClearITPendingBit:
  0325a:  93c5f5ff   not       a1, a1
  0325e:  0ea9       xw.c.sh   a1, 0x10(a0)
  03260:  8280       c.jr      ra

Delay_Init:
  03262:  83a78180   lw        a5, -0x7f8(gp)                  ; g_SystemCoreClock
  03266:  37177a00   lui       a4, 0x7a1                       ; 0x007A1000
  0326a:  13070720   addi      a4, a4, 0x200                   ; = 0x007A1200
  0326e:  b3d7e702   divu      a5, a5, a4
  03272:  93f7f70f   andi      a5, a5, 0xff
  03276:  238df18a   sb        a5, -0x746(gp)                  ; SRAM+0x13A
  0327a:  1307803e   addi      a4, zero, 0x3e8
  0327e:  b387e702   mul       a5, a5, a4
  03282:  239cf18a   sh        a5, -0x748(gp)                  ; SRAM+0x138
  03286:  8280       c.jr      ra

Delay_Us:
  03288:  b7f700e0   lui       a5, 0xe000f                     ; 0xE000F000 SysTick
  0328c:  d843       c.lw      a4, 4(a5)                       ; SysTick+0x4
  0328e:  8146       c.li      a3, 0
  03290:  799b       c.andi    a4, -2
  03292:  d8c3       c.sw      a4, 4(a5)                       ; SysTick+0x4
  03294:  03c7a18b   lbu       a4, -0x746(gp)                  ; SRAM+0x13A
  03298:  3306a702   mul       a2, a4, a0
  0329c:  90cb       c.sw      a2, 0x10(a5)                    ; SysTick+0x10
  0329e:  d4cb       c.sw      a3, 0x14(a5)                    ; SysTick+0x14
  032a0:  9843       c.lw      a4, 0(a5)                       ; SysTick+0x0
  032a2:  13670701   ori       a4, a4, 0x10
  032a6:  98c3       c.sw      a4, 0(a5)                       ; SysTick+0x0
  032a8:  9843       c.lw      a4, 0(a5)                       ; SysTick+0x0
  032aa:  13671702   ori       a4, a4, 0x21
  032ae:  98c3       c.sw      a4, 0(a5)                       ; SysTick+0x0
  032b0:  d843       c.lw      a4, 4(a5)                       ; SysTick+0x4
  032b2:  058b       c.andi    a4, 1
  032b4:  75df       c.beqz    a4, 0x32b0                      ; -> 0x32b0
  032b6:  9843       c.lw      a4, 0(a5)                       ; SysTick+0x0
  032b8:  799b       c.andi    a4, -2
  032ba:  98c3       c.sw      a4, 0(a5)                       ; SysTick+0x0
  032bc:  8280       c.jr      ra

Delay_Ms:
  032be:  b7f700e0   lui       a5, 0xe000f                     ; 0xE000F000 SysTick
  032c2:  d843       c.lw      a4, 4(a5)                       ; SysTick+0x4
  032c4:  8146       c.li      a3, 0
  032c6:  799b       c.andi    a4, -2
  032c8:  d8c3       c.sw      a4, 4(a5)                       ; SysTick+0x4
  032ca:  03d7818b   lhu       a4, -0x748(gp)                  ; SRAM+0x138
  032ce:  3306a702   mul       a2, a4, a0
  032d2:  90cb       c.sw      a2, 0x10(a5)                    ; SysTick+0x10
  032d4:  d4cb       c.sw      a3, 0x14(a5)                    ; SysTick+0x14
  032d6:  9843       c.lw      a4, 0(a5)                       ; SysTick+0x0
  032d8:  13670701   ori       a4, a4, 0x10
  032dc:  98c3       c.sw      a4, 0(a5)                       ; SysTick+0x0
  032de:  9843       c.lw      a4, 0(a5)                       ; SysTick+0x0
  032e0:  13671702   ori       a4, a4, 0x21
  032e4:  98c3       c.sw      a4, 0(a5)                       ; SysTick+0x0
  032e6:  d843       c.lw      a4, 4(a5)                       ; SysTick+0x4
  032e8:  058b       c.andi    a4, 1
  032ea:  75df       c.beqz    a4, 0x32e6                      ; -> 0x32e6
  032ec:  9843       c.lw      a4, 0(a5)                       ; SysTick+0x0
  032ee:  799b       c.andi    a4, -2
  032f0:  98c3       c.sw      a4, 0(a5)                       ; SysTick+0x0
  032f2:  8280       c.jr      ra

USART_Printf_Init:
  032f4:  8280       c.jr      ra

_IQ24div:
  032f6:  638e050e   beqz      a1, 0x33f2                      ; -> 0x33f2
  032fa:  4111       c.addi    sp, -0x10
  032fc:  9357f541   srai      a5, a0, 0x1f
  03300:  22c4       c.swsp    s0, 8(sp)
  03302:  33c4a500   xor       s0, a1, a0
  03306:  3d8d       c.xor     a0, a5
  03308:  1d8d       c.sub     a0, a5
  0330a:  93d7f541   srai      a5, a1, 0x1f
  0330e:  bd8d       c.xor     a1, a5
  03310:  9d8d       c.sub     a1, a5
  03312:  06c6       c.swsp    ra, 0xc(sp)
  03314:  26c2       c.swsp    s1, 4(sp)
  03316:  c167       c.lui     a5, 0x10                        ; 0x00010000
  03318:  63e0f506   bltu      a1,a5, 0x3378                   ; -> 0x3378
  0331c:  13d70501   srli      a4, a1, 0x10
  03320:  c147       c.li      a5, 0x10
  03322:  9306f00f   addi      a3, zero, 0xff
  03326:  63f4e600   bgeu      a3,a4, 0x332e                   ; -> 0x332e
  0332a:  2183       c.srli    a4, 8
  0332c:  e117       c.addi    a5, -8
  0332e:  bd46       c.li      a3, 0xf
  03330:  63f4e600   bgeu      a3,a4, 0x3338                   ; -> 0x3338
  03334:  1183       c.srli    a4, 4
  03336:  f117       c.addi    a5, -4
  03338:  8d46       c.li      a3, 3
  0333a:  63f4e600   bgeu      a3,a4, 0x3342                   ; -> 0x3342
  0333e:  0983       c.srli    a4, 2
  03340:  f917       c.addi    a5, -2
  03342:  93561700   srli      a3, a4, 1
  03346:  93c6f6ff   not       a3, a3
  0334a:  758f       c.and     a4, a3
  0334c:  998f       c.sub     a5, a4
  0334e:  13f7f70f   andi      a4, a5, 0xff
  03352:  b395e500   sll       a1, a1, a4
  03356:  b7040080   lui       s1, 0x80000                     ; 0x80000000
  0335a:  63979502   bne       a1,s1, 0x3388                   ; -> 0x3388
  0335e:  93f7f70f   andi      a5, a5, 0xff
  03362:  1d46       c.li      a2, 7
  03364:  637ef600   bgeu      a2,a5, 0x3380                   ; -> 0x3380
  03368:  6517       c.addi    a4, -7
  0336a:  3315e500   sll       a0, a0, a4
  0336e:  635d0406   bgez      s0, 0x33e8                      ; -> 0x33e8
  03372:  3305a040   neg       a0, a0
  03376:  8da8       c.j       0x33e8                          ; -> 0x33e8
  03378:  2e87       c.mv      a4, a1
  0337a:  93070002   addi      a5, zero, 0x20
  0337e:  55b7       c.j       0x3322                          ; -> 0x3322
  03380:  198e       c.sub     a2, a4
  03382:  3355c500   srl       a0, a0, a2
  03386:  e5b7       c.j       0x336e                          ; -> 0x336e
  03388:  93d76501   srli      a5, a1, 0x16
  0338c:  938707e0   addi      a5, a5, -0x200
  03390:  9566       c.lui     a3, 5                           ; 0x00005000
  03392:  9386c60a   addi      a3, a3, 0xac                    ; = 0x000050AC
  03396:  8a07       c.slli    a5, 2
  03398:  b697       c.add     a5, a3
  0339a:  9c43       c.lw      a5, 0(a5)
  0339c:  13066002   addi      a2, zero, 0x26
  033a0:  198e       c.sub     a2, a4
  033a2:  b3b6f702   mulhu     a3, a5, a5
  033a6:  b3b6b602   mulhu     a3, a3, a1
  033aa:  958f       c.sub     a5, a3
  033ac:  8607       c.slli    a5, 1
  033ae:  b3b6f702   mulhu     a3, a5, a5
  033b2:  b3b6b602   mulhu     a3, a3, a1
  033b6:  958f       c.sub     a5, a3
  033b8:  8607       c.slli    a5, 1
  033ba:  b3b6f702   mulhu     a3, a5, a5
  033be:  b3b5b602   mulhu     a1, a3, a1
  033c2:  8d8f       c.sub     a5, a1
  033c4:  b3b5a702   mulhu     a1, a5, a0
  033c8:  3385a702   mul       a0, a5, a0
  033cc:  ad22       c.jal     0x3536                          ; -> _IQ24div_helper
  033ce:  89e5       c.bnez    a1, 0x33d8                      ; -> 0x33d8
  033d0:  93c4e4ff   xori      s1, s1, -2
  033d4:  e3fda4f8   bgeu      s1,a0, 0x336e                   ; -> 0x336e
  033d8:  37050080   lui       a0, 0x80000                     ; 0x80000000
  033dc:  1345f5ff   not       a0, a0
  033e0:  63540400   bgez      s0, 0x33e8                      ; -> 0x33e8
  033e4:  37050080   lui       a0, 0x80000                     ; 0x80000000
  033e8:  b240       c.lwsp    ra, 0xc(sp)
  033ea:  2244       c.lwsp    s0, 8(sp)
  033ec:  9244       c.lwsp    s1, 4(sp)
  033ee:  4101       c.addi    sp, 0x10
  033f0:  8280       c.jr      ra
  033f2:  37050080   lui       a0, 0x80000                     ; 0x80000000
  033f6:  1345f5ff   not       a0, a0
  033fa:  8280       c.jr      ra

_IQ24mpy:
  033fc:  b307b502   mul       a5, a0, a1
  03400:  3315b502   mulh      a0, a0, a1
  03404:  e183       c.srli    a5, 0x18
  03406:  2205       c.slli    a0, 8
  03408:  5d8d       c.or      a0, a5
  0340a:  8280       c.jr      ra

_IQ24sqrt:
  0340c:  6352a00a   blez      a0, 0x34b0                      ; -> 0x34b0
  03410:  c166       c.lui     a3, 0x10                        ; 0x00010000
  03412:  2a87       c.mv      a4, a0
  03414:  93070002   addi      a5, zero, 0x20
  03418:  6345d500   blt       a0,a3, 0x3422                   ; -> 0x3422
  0341c:  13570501   srli      a4, a0, 0x10
  03420:  c147       c.li      a5, 0x10
  03422:  9306f00f   addi      a3, zero, 0xff
  03426:  63f4e600   bgeu      a3,a4, 0x342e                   ; -> 0x342e
  0342a:  2183       c.srli    a4, 8
  0342c:  e117       c.addi    a5, -8
  0342e:  bd46       c.li      a3, 0xf
  03430:  63f4e600   bgeu      a3,a4, 0x3438                   ; -> 0x3438
  03434:  1183       c.srli    a4, 4
  03436:  f117       c.addi    a5, -4
  03438:  8d46       c.li      a3, 3
  0343a:  63f4e600   bgeu      a3,a4, 0x3442                   ; -> 0x3442
  0343e:  0983       c.srli    a4, 2
  03440:  f917       c.addi    a5, -2
  03442:  93561700   srli      a3, a4, 1
  03446:  93c6f6ff   not       a3, a3
  0344a:  758f       c.and     a4, a3
  0344c:  998f       c.sub     a5, a4
  0344e:  3316f500   sll       a2, a0, a5
  03452:  13576601   srli      a4, a2, 0x16
  03456:  130707e0   addi      a4, a4, -0x200
  0345a:  9566       c.lui     a3, 5                           ; 0x00005000
  0345c:  9386c68a   addi      a3, a3, -0x754                  ; = 0x000048AC
  03460:  0a07       c.slli    a4, 2
  03462:  3697       c.add     a4, a3
  03464:  0843       c.lw      a0, 0(a4)
  03466:  370700c0   lui       a4, 0xc0000                     ; 0xC0000000
  0346a:  9907       c.addi    a5, 6
  0346c:  b336a602   mulhu     a3, a2, a0
  03470:  b3b6a602   mulhu     a3, a3, a0
  03474:  b306d740   sub       a3, a4, a3
  03478:  33b5a602   mulhu     a0, a3, a0
  0347c:  93161500   slli      a3, a0, 1
  03480:  33b5c602   mulhu     a0, a3, a2
  03484:  3335d502   mulhu     a0, a0, a3
  03488:  3305a740   sub       a0, a4, a0
  0348c:  3335d502   mulhu     a0, a0, a3
  03490:  13f71700   andi      a4, a5, 1
  03494:  0605       c.slli    a0, 1
  03496:  3335c502   mulhu     a0, a0, a2
  0349a:  19c7       c.beqz    a4, 0x34a8                      ; -> 0x34a8
  0349c:  37f704b5   lui       a4, 0xb504f                     ; 0xB504F000
  034a0:  13074733   addi      a4, a4, 0x334                   ; = 0xB504F334
  034a4:  3335e502   mulhu     a0, a0, a4
  034a8:  8583       c.srli    a5, 1
  034aa:  3355f500   srl       a0, a0, a5
  034ae:  8280       c.jr      ra
  034b0:  0145       c.li      a0, 0
  034b2:  8280       c.jr      ra

_IQ24toF:
  034b4:  35cd       c.beqz    a0, 0x3530                      ; -> 0x3530
  034b6:  8146       c.li      a3, 0
  034b8:  63550500   bgez      a0, 0x34c2                      ; -> 0x34c2
  034bc:  3305a040   neg       a0, a0
  034c0:  8546       c.li      a3, 1
  034c2:  c167       c.lui     a5, 0x10                        ; 0x00010000
  034c4:  fe06       c.slli    a3, 0x1f
  034c6:  6341f506   blt       a0,a5, 0x3528                   ; -> 0x3528
  034ca:  13570501   srli      a4, a0, 0x10
  034ce:  4146       c.li      a2, 0x10
  034d0:  9307f00f   addi      a5, zero, 0xff
  034d4:  63f4e700   bgeu      a5,a4, 0x34dc                   ; -> 0x34dc
  034d8:  2183       c.srli    a4, 8
  034da:  6116       c.addi    a2, -8
  034dc:  bd47       c.li      a5, 0xf
  034de:  63f4e700   bgeu      a5,a4, 0x34e6                   ; -> 0x34e6
  034e2:  1183       c.srli    a4, 4
  034e4:  7116       c.addi    a2, -4
  034e6:  8d47       c.li      a5, 3
  034e8:  63f4e700   bgeu      a5,a4, 0x34f0                   ; -> 0x34f0
  034ec:  0983       c.srli    a4, 2
  034ee:  7916       c.addi    a2, -2
  034f0:  93571700   srli      a5, a4, 1
  034f4:  93c7f7ff   not       a5, a5
  034f8:  f98f       c.and     a5, a4
  034fa:  3307f640   sub       a4, a2, a5
  034fe:  3317e500   sll       a4, a0, a4
  03502:  370580ff   lui       a0, 0xff800                     ; 0xFF800000
  03506:  e98e       c.and     a3, a0
  03508:  0607       c.slli    a4, 1
  0350a:  3385c740   sub       a0, a5, a2
  0350e:  2583       c.srli    a4, 9
  03510:  13056508   addi      a0, a0, 0x86
  03514:  b7078080   lui       a5, 0x80800                     ; 0x80800000
  03518:  d98e       c.or      a3, a4
  0351a:  fd17       c.addi    a5, -1                          ; = 0x807FFFFF
  0351c:  1375f50f   andi      a0, a0, 0xff
  03520:  fd8e       c.and     a3, a5
  03522:  5e05       c.slli    a0, 0x17
  03524:  558d       c.or      a0, a3
  03526:  8280       c.jr      ra
  03528:  2a87       c.mv      a4, a0
  0352a:  13060002   addi      a2, zero, 0x20
  0352e:  4db7       c.j       0x34d0                          ; -> 0x34d0
  03530:  13050000   mv        a0, zero
  03534:  8280       c.jr      ra

_IQ24div_helper:
  03536:  09ca       c.beqz    a2, 0x3548                      ; -> 0x3548
  03538:  fd47       c.li      a5, 0x1f
  0353a:  63d8c700   bge       a5,a2, 0x354a                   ; -> 0x354a
  0353e:  0116       c.addi    a2, -0x20
  03540:  33d5c500   srl       a0, a1, a2
  03544:  0147       c.li      a4, 0
  03546:  ba85       c.mv      a1, a4
  03548:  8280       c.jr      ra
  0354a:  93070002   addi      a5, zero, 0x20
  0354e:  918f       c.sub     a5, a2
  03550:  33d7c500   srl       a4, a1, a2
  03554:  3355c500   srl       a0, a0, a2
  03558:  b395f500   sll       a1, a1, a5
  0355c:  4d8d       c.or      a0, a1
  0355e:  e5b7       c.j       0x3546                          ; -> 0x3546

__addsf3:
  03560:  4111       c.addi    sp, -0x10
  03562:  37078000   lui       a4, 0x800                       ; 0x00800000
  03566:  7d17       c.addi    a4, -1                          ; = 0x007FFFFF
  03568:  13d67501   srli      a2, a1, 0x17
  0356c:  22c4       c.swsp    s0, 8(sp)
  0356e:  13547501   srli      s0, a0, 0x17
  03572:  b377a700   and       a5, a4, a0
  03576:  26c2       c.swsp    s1, 4(sp)
  03578:  6d8f       c.and     a4, a1
  0357a:  1374f40f   andi      s0, s0, 0xff
  0357e:  1376f60f   andi      a2, a2, 0xff
  03582:  06c6       c.swsp    ra, 0xc(sp)
  03584:  4ac0       c.swsp    s2, 0(sp)
  03586:  9354f501   srli      s1, a0, 0x1f
  0358a:  fd81       c.srli    a1, 0x1f
  0358c:  8e07       c.slli    a5, 3
  0358e:  0e07       c.slli    a4, 3
  03590:  b306c440   sub       a3, s0, a2
  03594:  639cb414   bne       s1,a1, 0x36ec                   ; -> 0x36ec
  03598:  6359d006   blez      a3, 0x360a                      ; -> 0x360a
  0359c:  9305f00f   addi      a1, zero, 0xff
  035a0:  09ee       c.bnez    a2, 0x35ba                      ; -> 0x35ba
  035a2:  09cb       c.beqz    a4, 0x35b4                      ; -> 0x35b4
  035a4:  1386f6ff   addi      a2, a3, -1
  035a8:  01e6       c.bnez    a2, 0x35b0                      ; -> 0x35b0
  035aa:  ba97       c.add     a5, a4
  035ac:  0544       c.li      s0, 1
  035ae:  25a8       c.j       0x35e6                          ; -> 0x35e6
  035b0:  639bb600   bne       a3,a1, 0x35c6                   ; -> 0x35c6
  035b4:  3684       c.mv      s0, a3
  035b6:  3e87       c.mv      a4, a5
  035b8:  31a4       c.j       0x37c4                          ; -> 0x37c4
  035ba:  e30eb4fe   beq       s0,a1, 0x35b6                   ; -> 0x35b6
  035be:  37060004   lui       a2, 0x4000                      ; 0x04000000
  035c2:  518f       c.or      a4, a2
  035c4:  3686       c.mv      a2, a3
  035c6:  ed45       c.li      a1, 0x1b
  035c8:  8546       c.li      a3, 1
  035ca:  63cdc500   blt       a1,a2, 0x35e4                   ; -> 0x35e4
  035ce:  93060002   addi      a3, zero, 0x20
  035d2:  918e       c.sub     a3, a2
  035d4:  b355c700   srl       a1, a4, a2
  035d8:  3317d700   sll       a4, a4, a3
  035dc:  3337e000   snez      a4, a4
  035e0:  b3e6e500   or        a3, a1, a4
  035e4:  b697       c.add     a5, a3
  035e6:  13975700   slli      a4, a5, 5
  035ea:  6359070c   bgez      a4, 0x36bc                      ; -> 0x36bc
  035ee:  0504       c.addi    s0, 1
  035f0:  1307f00f   addi      a4, zero, 0xff
  035f4:  630fe426   beq       s0,a4, 0x3872                   ; -> 0x3872
  035f8:  b706007e   lui       a3, 0x7e000                     ; 0x7E000000
  035fc:  13d71700   srli      a4, a5, 1
  03600:  fd16       c.addi    a3, -1                          ; = 0x7DFFFFFF
  03602:  758f       c.and     a4, a3
  03604:  858b       c.andi    a5, 1
  03606:  d98f       c.or      a5, a4
  03608:  55a8       c.j       0x36bc                          ; -> 0x36bc
  0360a:  a9ca       c.beqz    a3, 0x365c                      ; -> 0x365c
  0360c:  b3068640   sub       a3, a2, s0
  03610:  1305f00f   addi      a0, zero, 0xff
  03614:  19e8       c.bnez    s0, 0x362a                      ; -> 0x362a
  03616:  638b0724   beqz      a5, 0x386c                      ; -> 0x386c
  0361a:  9385f6ff   addi      a1, a3, -1
  0361e:  d1d5       c.beqz    a1, 0x35aa                      ; -> 0x35aa
  03620:  639ba600   bne       a3,a0, 0x3636                   ; -> 0x3636
  03624:  1304f00f   addi      s0, zero, 0xff
  03628:  71aa       c.j       0x37c4                          ; -> 0x37c4
  0362a:  e30da6fe   beq       a2,a0, 0x3624                   ; -> 0x3624
  0362e:  b7050004   lui       a1, 0x4000                      ; 0x04000000
  03632:  cd8f       c.or      a5, a1
  03634:  b685       c.mv      a1, a3
  03636:  6d45       c.li      a0, 0x1b
  03638:  8546       c.li      a3, 1
  0363a:  634db500   blt       a0,a1, 0x3654                   ; -> 0x3654
  0363e:  93060002   addi      a3, zero, 0x20
  03642:  8d8e       c.sub     a3, a1
  03644:  33d5b700   srl       a0, a5, a1
  03648:  b397d700   sll       a5, a5, a3
  0364c:  b337f000   snez      a5, a5
  03650:  b366f500   or        a3, a0, a5
  03654:  b387e600   add       a5, a3, a4
  03658:  3284       c.mv      s0, a2
  0365a:  71b7       c.j       0x35e6                          ; -> 0x35e6
  0365c:  93061400   addi      a3, s0, 1
  03660:  13f6e60f   andi      a2, a3, 0xfe
  03664:  21e6       c.bnez    a2, 0x36ac                      ; -> 0x36ac
  03666:  15ec       c.bnez    s0, 0x36a2                      ; -> 0x36a2
  03668:  638f071e   beqz      a5, 0x3866                      ; -> 0x3866
  0366c:  2dc3       c.beqz    a4, 0x36ce                      ; -> 0x36ce
  0366e:  3e97       c.add     a4, a5
  03670:  93175700   slli      a5, a4, 5
  03674:  63d80714   bgez      a5, 0x37c4                      ; -> 0x37c4
  03678:  b707801f   lui       a5, 0x1f800                     ; 0x1F800000
  0367c:  0d83       c.srli    a4, 3
  0367e:  fd17       c.addi    a5, -1                          ; = 0x1F7FFFFF
  03680:  f98f       c.and     a5, a4
  03682:  0544       c.li      s0, 1
  03684:  1374f40f   andi      s0, s0, 0xff
  03688:  a607       c.slli    a5, 9
  0368a:  5e04       c.slli    s0, 0x17
  0368c:  a583       c.srli    a5, 9
  0368e:  5d8c       c.or      s0, a5
  03690:  1395f401   slli      a0, s1, 0x1f
  03694:  b240       c.lwsp    ra, 0xc(sp)
  03696:  418d       c.or      a0, s0
  03698:  2244       c.lwsp    s0, 8(sp)
  0369a:  9244       c.lwsp    s1, 4(sp)
  0369c:  0249       c.lwsp    s2, 0(sp)
  0369e:  4101       c.addi    sp, 0x10
  036a0:  8280       c.jr      ra
  036a2:  c9d3       c.beqz    a5, 0x3624                      ; -> 0x3624
  036a4:  63110716   bnez      a4, 0x3806                      ; -> 0x3806
  036a8:  3e87       c.mv      a4, a5
  036aa:  adbf       c.j       0x3624                          ; -> 0x3624
  036ac:  1306f00f   addi      a2, zero, 0xff
  036b0:  6380c61c   beq       a3,a2, 0x3870                   ; -> 0x3870
  036b4:  3e97       c.add     a4, a5
  036b6:  93571700   srli      a5, a4, 1
  036ba:  3684       c.mv      s0, a3
  036bc:  13f77700   andi      a4, a5, 7
  036c0:  19c7       c.beqz    a4, 0x36ce                      ; -> 0x36ce
  036c2:  13f7f700   andi      a4, a5, 0xf
  036c6:  9146       c.li      a3, 4
  036c8:  6303d700   beq       a4,a3, 0x36ce                   ; -> 0x36ce
  036cc:  b697       c.add     a5, a3
  036ce:  13975700   slli      a4, a5, 5
  036d2:  e35207ee   bgez      a4, 0x35b6                      ; -> 0x35b6
  036d6:  0504       c.addi    s0, 1
  036d8:  1307f00f   addi      a4, zero, 0xff
  036dc:  630be418   beq       s0,a4, 0x3872                   ; -> 0x3872
  036e0:  3707801f   lui       a4, 0x1f800                     ; 0x1F800000
  036e4:  8d83       c.srli    a5, 3
  036e6:  7d17       c.addi    a4, -1                          ; = 0x1F7FFFFF
  036e8:  f98f       c.and     a5, a4
  036ea:  69bf       c.j       0x3684                          ; -> 0x3684
  036ec:  6352d006   blez      a3, 0x3750                      ; -> 0x3750
  036f0:  39e6       c.bnez    a2, 0x373e                      ; -> 0x373e
  036f2:  e30107ec   beqz      a4, 0x35b4                      ; -> 0x35b4
  036f6:  1386f6ff   addi      a2, a3, -1
  036fa:  01e6       c.bnez    a2, 0x3702                      ; -> 0x3702
  036fc:  998f       c.sub     a5, a4
  036fe:  0544       c.li      s0, 1
  03700:  2da0       c.j       0x372a                          ; -> 0x372a
  03702:  9305f00f   addi      a1, zero, 0xff
  03706:  e387b6ea   beq       a3,a1, 0x35b4                   ; -> 0x35b4
  0370a:  ed45       c.li      a1, 0x1b
  0370c:  8546       c.li      a3, 1
  0370e:  63cdc500   blt       a1,a2, 0x3728                   ; -> 0x3728
  03712:  93060002   addi      a3, zero, 0x20
  03716:  918e       c.sub     a3, a2
  03718:  b355c700   srl       a1, a4, a2
  0371c:  3317d700   sll       a4, a4, a3
  03720:  3337e000   snez      a4, a4
  03724:  b3e6e500   or        a3, a1, a4
  03728:  958f       c.sub     a5, a3
  0372a:  13975700   slli      a4, a5, 5
  0372e:  e35707f8   bgez      a4, 0x36bc                      ; -> 0x36bc
  03732:  37090004   lui       s2, 0x4000                      ; 0x04000000
  03736:  7d19       c.addi    s2, -1                          ; = 0x03FFFFFF
  03738:  33f92701   and       s2, a5, s2
  0373c:  e5a0       c.j       0x3824                          ; -> 0x3824
  0373e:  1306f00f   addi      a2, zero, 0xff
  03742:  e30ac4e6   beq       s0,a2, 0x35b6                   ; -> 0x35b6
  03746:  37060004   lui       a2, 0x4000                      ; 0x04000000
  0374a:  518f       c.or      a4, a2
  0374c:  3686       c.mv      a2, a3
  0374e:  75bf       c.j       0x370a                          ; -> 0x370a
  03750:  b9ce       c.beqz    a3, 0x37ae                      ; -> 0x37ae
  03752:  b3068640   sub       a3, a2, s0
  03756:  05e0       c.bnez    s0, 0x3776                      ; -> 0x3776
  03758:  63890710   beqz      a5, 0x386a                      ; -> 0x386a
  0375c:  1385f6ff   addi      a0, a3, -1
  03760:  09e5       c.bnez    a0, 0x376a                      ; -> 0x376a
  03762:  b307f740   sub       a5, a4, a5
  03766:  ae84       c.mv      s1, a1
  03768:  59bf       c.j       0x36fe                          ; -> 0x36fe
  0376a:  1308f00f   addi      a6, zero, 0xff
  0376e:  639c0601   bne       a3,a6, 0x3786                   ; -> 0x3786
  03772:  ae84       c.mv      s1, a1
  03774:  45bd       c.j       0x3624                          ; -> 0x3624
  03776:  1305f00f   addi      a0, zero, 0xff
  0377a:  e30ca6fe   beq       a2,a0, 0x3772                   ; -> 0x3772
  0377e:  37050004   lui       a0, 0x4000                      ; 0x04000000
  03782:  c98f       c.or      a5, a0
  03784:  3685       c.mv      a0, a3
  03786:  6d48       c.li      a6, 0x1b
  03788:  8546       c.li      a3, 1
  0378a:  634da800   blt       a6,a0, 0x37a4                   ; -> 0x37a4
  0378e:  93060002   addi      a3, zero, 0x20
  03792:  898e       c.sub     a3, a0
  03794:  33d8a700   srl       a6, a5, a0
  03798:  b397d700   sll       a5, a5, a3
  0379c:  b337f000   snez      a5, a5
  037a0:  b366f800   or        a3, a6, a5
  037a4:  b307d740   sub       a5, a4, a3
  037a8:  3284       c.mv      s0, a2
  037aa:  ae84       c.mv      s1, a1
  037ac:  bdbf       c.j       0x372a                          ; -> 0x372a
  037ae:  93061400   addi      a3, s0, 1
  037b2:  93f6e60f   andi      a3, a3, 0xfe
  037b6:  b1ee       c.bnez    a3, 0x3812                      ; -> 0x3812
  037b8:  29e4       c.bnez    s0, 0x3802                      ; -> 0x3802
  037ba:  85e3       c.bnez    a5, 0x37da                      ; -> 0x37da
  037bc:  8144       c.li      s1, 0
  037be:  e30307ec   beqz      a4, 0x3684                      ; -> 0x3684
  037c2:  ae84       c.mv      s1, a1
  037c4:  93573700   srli      a5, a4, 3
  037c8:  1307f00f   addi      a4, zero, 0xff
  037cc:  e31ce4ea   bne       s0,a4, 0x3684                   ; -> 0x3684
  037d0:  e38a07ea   beqz      a5, 0x3684                      ; -> 0x3684
  037d4:  b7074000   lui       a5, 0x400                       ; 0x00400000
  037d8:  1da0       c.j       0x37fe                          ; -> 0x37fe
  037da:  e30a07ee   beqz      a4, 0x36ce                      ; -> 0x36ce
  037de:  b386e740   sub       a3, a5, a4
  037e2:  13965600   slli      a2, a3, 5
  037e6:  63590600   bgez      a2, 0x37f8                      ; -> 0x37f8
  037ea:  b307f740   sub       a5, a4, a5
  037ee:  ae84       c.mv      s1, a1
  037f0:  0144       c.li      s0, 0
  037f2:  e38907e8   beqz      a5, 0x3684                      ; -> 0x3684
  037f6:  d9b5       c.j       0x36bc                          ; -> 0x36bc
  037f8:  3687       c.mv      a4, a3
  037fa:  e9f6       c.bnez    a3, 0x37c4                      ; -> 0x37c4
  037fc:  8147       c.li      a5, 0
  037fe:  8144       c.li      s1, 0
  03800:  51b5       c.j       0x3684                          ; -> 0x3684
  03802:  e39107ea   bnez      a5, 0x36a4                      ; -> 0x36a4
  03806:  8144       c.li      s1, 0
  03808:  1304f00f   addi      s0, zero, 0xff
  0380c:  b7074000   lui       a5, 0x400                       ; 0x00400000
  03810:  95bd       c.j       0x3684                          ; -> 0x3684
  03812:  3389e740   sub       s2, a5, a4
  03816:  93165900   slli      a3, s2, 5
  0381a:  63db0602   bgez      a3, 0x3850                      ; -> 0x3850
  0381e:  3309f740   sub       s2, a4, a5
  03822:  ae84       c.mv      s1, a1
  03824:  4a85       c.mv      a0, s2
  03826:  ef003005   jal       0x4078                          ; -> __clzsi2
  0382a:  6d15       c.addi    a0, -5
  0382c:  3319a900   sll       s2, s2, a0
  03830:  63448502   blt       a0,s0, 0x3858                   ; -> 0x3858
  03834:  018d       c.sub     a0, s0
  03836:  0505       c.addi    a0, 1
  03838:  13070002   addi      a4, zero, 0x20
  0383c:  098f       c.sub     a4, a0
  0383e:  b357a900   srl       a5, s2, a0
  03842:  3319e900   sll       s2, s2, a4
  03846:  33392001   snez      s2, s2
  0384a:  b3e72701   or        a5, a5, s2
  0384e:  4db7       c.j       0x37f0                          ; -> 0x37f0
  03850:  e31a09fc   bnez      s2, 0x3824                      ; -> 0x3824
  03854:  0144       c.li      s0, 0
  03856:  5db7       c.j       0x37fc                          ; -> 0x37fc
  03858:  b70700fc   lui       a5, 0xfc000                     ; 0xFC000000
  0385c:  fd17       c.addi    a5, -1                          ; = 0xFBFFFFFF
  0385e:  098c       c.sub     s0, a0
  03860:  b377f900   and       a5, s2, a5
  03864:  a1bd       c.j       0x36bc                          ; -> 0x36bc
  03866:  ba87       c.mv      a5, a4
  03868:  61b7       c.j       0x37f0                          ; -> 0x37f0
  0386a:  ae84       c.mv      s1, a1
  0386c:  3684       c.mv      s0, a3
  0386e:  99bf       c.j       0x37c4                          ; -> 0x37c4
  03870:  3684       c.mv      s0, a3
  03872:  8147       c.li      a5, 0
  03874:  01bd       c.j       0x3684                          ; -> 0x3684

__gesf2:
  03876:  37078000   lui       a4, 0x800                       ; 0x00800000
  0387a:  7d17       c.addi    a4, -1                          ; = 0x007FFFFF
  0387c:  3376a700   and       a2, a4, a0
  03880:  93567501   srli      a3, a0, 0x17
  03884:  93f6f60f   andi      a3, a3, 0xff
  03888:  9357f501   srli      a5, a0, 0x1f
  0388c:  6d8f       c.and     a4, a1
  0388e:  93d8f501   srli      a7, a1, 0x1f
  03892:  11c6       c.beqz    a2, 0x389e                      ; -> 0x389e
  03894:  138816f0   addi      a6, a3, -0xff
  03898:  7955       c.li      a0, -2
  0389a:  630b0804   beqz      a6, 0x38f0                      ; -> 0x38f0
  0389e:  dd81       c.srli    a1, 0x17
  038a0:  93f5f50f   andi      a1, a1, 0xff
  038a4:  11c7       c.beqz    a4, 0x38b0                      ; -> 0x38b0
  038a6:  138815f0   addi      a6, a1, -0xff
  038aa:  7955       c.li      a0, -2
  038ac:  63020804   beqz      a6, 0x38f0                      ; -> 0x38f0
  038b0:  33e5c600   or        a0, a3, a2
  038b4:  33e8e500   or        a6, a1, a4
  038b8:  19e5       c.bnez    a0, 0x38c6                      ; -> 0x38c6
  038ba:  630b0802   beqz      a6, 0x38f0                      ; -> 0x38f0
  038be:  13951800   slli      a0, a7, 1
  038c2:  7d15       c.addi    a0, -1
  038c4:  8280       c.jr      ra
  038c6:  63170800   bnez      a6, 0x38d4                      ; -> 0x38d4
  038ca:  b307f040   neg       a5, a5
  038ce:  13e51700   ori       a0, a5, 1
  038d2:  8280       c.jr      ra
  038d4:  e39b17ff   bne       a5,a7, 0x38ca                   ; -> 0x38ca
  038d8:  e3c9d5fe   blt       a1,a3, 0x38ca                   ; -> 0x38ca
  038dc:  63d5b600   bge       a3,a1, 0x38e6                   ; -> 0x38e6
  038e0:  13951700   slli      a0, a5, 1
  038e4:  f9bf       c.j       0x38c2                          ; -> 0x38c2
  038e6:  e362c7fe   bltu      a4,a2, 0x38ca                   ; -> 0x38ca
  038ea:  0145       c.li      a0, 0
  038ec:  e36ae6fe   bltu      a2,a4, 0x38e0                   ; -> 0x38e0
  038f0:  8280       c.jr      ra

__lesf2:
  038f2:  37078000   lui       a4, 0x800                       ; 0x00800000
  038f6:  7d17       c.addi    a4, -1                          ; = 0x007FFFFF
  038f8:  3376a700   and       a2, a4, a0
  038fc:  93567501   srli      a3, a0, 0x17
  03900:  93f6f60f   andi      a3, a3, 0xff
  03904:  9357f501   srli      a5, a0, 0x1f
  03908:  6d8f       c.and     a4, a1
  0390a:  93d8f501   srli      a7, a1, 0x1f
  0390e:  11c6       c.beqz    a2, 0x391a                      ; -> 0x391a
  03910:  138816f0   addi      a6, a3, -0xff
  03914:  0945       c.li      a0, 2
  03916:  630b0804   beqz      a6, 0x396c                      ; -> 0x396c
  0391a:  dd81       c.srli    a1, 0x17
  0391c:  93f5f50f   andi      a1, a1, 0xff
  03920:  11c7       c.beqz    a4, 0x392c                      ; -> 0x392c
  03922:  138815f0   addi      a6, a1, -0xff
  03926:  0945       c.li      a0, 2
  03928:  63020804   beqz      a6, 0x396c                      ; -> 0x396c
  0392c:  33e5c600   or        a0, a3, a2
  03930:  33e8e500   or        a6, a1, a4
  03934:  19e5       c.bnez    a0, 0x3942                      ; -> 0x3942
  03936:  630b0802   beqz      a6, 0x396c                      ; -> 0x396c
  0393a:  13951800   slli      a0, a7, 1
  0393e:  7d15       c.addi    a0, -1
  03940:  8280       c.jr      ra
  03942:  63170800   bnez      a6, 0x3950                      ; -> 0x3950
  03946:  b307f040   neg       a5, a5
  0394a:  13e51700   ori       a0, a5, 1
  0394e:  8280       c.jr      ra
  03950:  e39b17ff   bne       a5,a7, 0x3946                   ; -> 0x3946
  03954:  e3c9d5fe   blt       a1,a3, 0x3946                   ; -> 0x3946
  03958:  63d5b600   bge       a3,a1, 0x3962                   ; -> 0x3962
  0395c:  13951700   slli      a0, a5, 1
  03960:  f9bf       c.j       0x393e                          ; -> 0x393e
  03962:  e362c7fe   bltu      a4,a2, 0x3946                   ; -> 0x3946
  03966:  0145       c.li      a0, 0
  03968:  e36ae6fe   bltu      a2,a4, 0x395c                   ; -> 0x395c
  0396c:  8280       c.jr      ra

__mulsf3:
  0396e:  0111       c.addi    sp, -0x20
  03970:  4ac8       c.swsp    s2, 0x10(sp)
  03972:  13597501   srli      s2, a0, 0x17
  03976:  26ca       c.swsp    s1, 0x14(sp)
  03978:  4ec6       c.swsp    s3, 0xc(sp)
  0397a:  56c2       c.swsp    s5, 4(sp)
  0397c:  93149500   slli      s1, a0, 9
  03980:  06ce       c.swsp    ra, 0x1c(sp)
  03982:  22cc       c.swsp    s0, 0x18(sp)
  03984:  52c4       c.swsp    s4, 8(sp)
  03986:  1379f90f   andi      s2, s2, 0xff
  0398a:  ae8a       c.mv      s5, a1
  0398c:  a580       c.srli    s1, 9
  0398e:  9359f501   srli      s3, a0, 0x1f
  03992:  63020912   beqz      s2, 0x3ab6                      ; -> 0x3ab6
  03996:  9307f00f   addi      a5, zero, 0xff
  0399a:  630af912   beq       s2,a5, 0x3ace                   ; -> 0x3ace
  0399e:  8e04       c.slli    s1, 3
  039a0:  b7070004   lui       a5, 0x4000                      ; 0x04000000
  039a4:  dd8c       c.or      s1, a5
  039a6:  130919f8   addi      s2, s2, -0x7f
  039aa:  014a       c.li      s4, 0
  039ac:  93d77a01   srli      a5, s5, 0x17
  039b0:  13949a00   slli      s0, s5, 9
  039b4:  93f7f70f   andi      a5, a5, 0xff
  039b8:  2580       c.srli    s0, 9
  039ba:  93dafa01   srli      s5, s5, 0x1f
  039be:  63800712   beqz      a5, 0x3ade                      ; -> 0x3ade
  039c2:  1307f00f   addi      a4, zero, 0xff
  039c6:  6387e712   beq       a5,a4, 0x3af4                   ; -> 0x3af4
  039ca:  0e04       c.slli    s0, 3
  039cc:  37070004   lui       a4, 0x4000                      ; 0x04000000
  039d0:  598c       c.or      s0, a4
  039d2:  938717f8   addi      a5, a5, -0x7f
  039d6:  0147       c.li      a4, 0
  039d8:  3e99       c.add     s2, a5
  039da:  93172a00   slli      a5, s4, 2
  039de:  d98f       c.or      a5, a4
  039e0:  a946       c.li      a3, 0xa
  039e2:  13061900   addi      a2, s2, 1
  039e6:  63c8f614   blt       a3,a5, 0x3b36                   ; -> 0x3b36
  039ea:  8945       c.li      a1, 2
  039ec:  b3c95901   xor       s3, s3, s5
  039f0:  8546       c.li      a3, 1
  039f2:  63c9f510   blt       a1,a5, 0x3b04                   ; -> 0x3b04
  039f6:  fd17       c.addi    a5, -1
  039f8:  63f3f612   bgeu      a3,a5, 0x3b1e                   ; -> 0x3b1e
  039fc:  13d70401   srli      a4, s1, 0x10
  03a00:  93570401   srli      a5, s0, 0x10
  03a04:  c204       c.slli    s1, 0x10
  03a06:  4204       c.slli    s0, 0x10
  03a08:  c180       c.srli    s1, 0x10
  03a0a:  4180       c.srli    s0, 0x10
  03a0c:  b3059402   mul       a1, s0, s1
  03a10:  33048702   mul       s0, a4, s0
  03a14:  3307f702   mul       a4, a4, a5
  03a18:  b3879702   mul       a5, a5, s1
  03a1c:  b3868700   add       a3, a5, s0
  03a20:  93d70501   srli      a5, a1, 0x10
  03a24:  b697       c.add     a5, a3
  03a26:  63f48700   bgeu      a5,s0, 0x3a2e                   ; -> 0x3a2e
  03a2a:  c166       c.lui     a3, 0x10                        ; 0x00010000
  03a2c:  3697       c.add     a4, a3
  03a2e:  c205       c.slli    a1, 0x10
  03a30:  93960701   slli      a3, a5, 0x10
  03a34:  c181       c.srli    a1, 0x10
  03a36:  ae96       c.add     a3, a1
  03a38:  c183       c.srli    a5, 0x10
  03a3a:  13946600   slli      s0, a3, 6
  03a3e:  ba97       c.add     a5, a4
  03a40:  9a07       c.slli    a5, 6
  03a42:  33348000   snez      s0, s0
  03a46:  e982       c.srli    a3, 0x1a
  03a48:  558c       c.or      s0, a3
  03a4a:  13974700   slli      a4, a5, 4
  03a4e:  5d8c       c.or      s0, a5
  03a50:  635c070e   bgez      a4, 0x3b48                      ; -> 0x3b48
  03a54:  93571400   srli      a5, s0, 1
  03a58:  0588       c.andi    s0, 1
  03a5a:  5d8c       c.or      s0, a5
  03a5c:  1307f607   addi      a4, a2, 0x7f
  03a60:  6356e00e   blez      a4, 0x3b4c                      ; -> 0x3b4c
  03a64:  93777400   andi      a5, s0, 7
  03a68:  99c7       c.beqz    a5, 0x3a76                      ; -> 0x3a76
  03a6a:  9377f400   andi      a5, s0, 0xf
  03a6e:  9146       c.li      a3, 4
  03a70:  6383d700   beq       a5,a3, 0x3a76                   ; -> 0x3a76
  03a74:  3694       c.add     s0, a3
  03a76:  93174400   slli      a5, s0, 4
  03a7a:  63d80700   bgez      a5, 0x3a8a                      ; -> 0x3a8a
  03a7e:  b70700f8   lui       a5, 0xf8000                     ; 0xF8000000
  03a82:  fd17       c.addi    a5, -1                          ; = 0xF7FFFFFF
  03a84:  7d8c       c.and     s0, a5
  03a86:  13070608   addi      a4, a2, 0x80
  03a8a:  9307e00f   addi      a5, zero, 0xfe
  03a8e:  63c7e710   blt       a5,a4, 0x3b9c                   ; -> 0x3b9c
  03a92:  93573400   srli      a5, s0, 3
  03a96:  f240       c.lwsp    ra, 0x1c(sp)
  03a98:  6244       c.lwsp    s0, 0x18(sp)
  03a9a:  a607       c.slli    a5, 9
  03a9c:  5e07       c.slli    a4, 0x17
  03a9e:  a583       c.srli    a5, 9
  03aa0:  fe09       c.slli    s3, 0x1f
  03aa2:  5d8f       c.or      a4, a5
  03aa4:  d244       c.lwsp    s1, 0x14(sp)
  03aa6:  4249       c.lwsp    s2, 0x10(sp)
  03aa8:  224a       c.lwsp    s4, 8(sp)
  03aaa:  924a       c.lwsp    s5, 4(sp)
  03aac:  33653701   or        a0, a4, s3
  03ab0:  b249       c.lwsp    s3, 0xc(sp)
  03ab2:  0561       c.addi16sp sp, 0x20
  03ab4:  8280       c.jr      ra
  03ab6:  8dc0       c.beqz    s1, 0x3ad8                      ; -> 0x3ad8
  03ab8:  2685       c.mv      a0, s1
  03aba:  7d2b       c.jal     0x4078                          ; -> __clzsi2
  03abc:  9307b5ff   addi      a5, a0, -5
  03ac0:  1309a0f8   addi      s2, zero, -0x76
  03ac4:  b394f400   sll       s1, s1, a5
  03ac8:  3309a940   sub       s2, s2, a0
  03acc:  f9bd       c.j       0x39aa                          ; -> 0x39aa
  03ace:  094a       c.li      s4, 2
  03ad0:  e38e04ec   beqz      s1, 0x39ac                      ; -> 0x39ac
  03ad4:  0d4a       c.li      s4, 3
  03ad6:  d9bd       c.j       0x39ac                          ; -> 0x39ac
  03ad8:  0149       c.li      s2, 0
  03ada:  054a       c.li      s4, 1
  03adc:  c1bd       c.j       0x39ac                          ; -> 0x39ac
  03ade:  05c0       c.beqz    s0, 0x3afe                      ; -> 0x3afe
  03ae0:  2285       c.mv      a0, s0
  03ae2:  592b       c.jal     0x4078                          ; -> __clzsi2
  03ae4:  9307b5ff   addi      a5, a0, -5
  03ae8:  3314f400   sll       s0, s0, a5
  03aec:  9307a0f8   addi      a5, zero, -0x76
  03af0:  898f       c.sub     a5, a0
  03af2:  d5b5       c.j       0x39d6                          ; -> 0x39d6
  03af4:  0947       c.li      a4, 2
  03af6:  e30104ee   beqz      s0, 0x39d8                      ; -> 0x39d8
  03afa:  0d47       c.li      a4, 3
  03afc:  f1bd       c.j       0x39d8                          ; -> 0x39d8
  03afe:  8147       c.li      a5, 0
  03b00:  0547       c.li      a4, 1
  03b02:  d9bd       c.j       0x39d8                          ; -> 0x39d8
  03b04:  b397f600   sll       a5, a3, a5
  03b08:  93f60753   andi      a3, a5, 0x530
  03b0c:  9dea       c.bnez    a3, 0x3b42                      ; -> 0x3b42
  03b0e:  93f60724   andi      a3, a5, 0x240
  03b12:  bdee       c.bnez    a3, 0x3b90                      ; -> 0x3b90
  03b14:  93f78708   andi      a5, a5, 0x88
  03b18:  e38207ee   beqz      a5, 0x39fc                      ; -> 0x39fc
  03b1c:  d689       c.mv      s3, s5
  03b1e:  8947       c.li      a5, 2
  03b20:  630ef706   beq       a4,a5, 0x3b9c                   ; -> 0x3b9c
  03b24:  8d47       c.li      a5, 3
  03b26:  6305f706   beq       a4,a5, 0x3b90                   ; -> 0x3b90
  03b2a:  8547       c.li      a5, 1
  03b2c:  e318f7f2   bne       a4,a5, 0x3a5c                   ; -> 0x3a5c
  03b30:  8147       c.li      a5, 0
  03b32:  0147       c.li      a4, 0
  03b34:  8db7       c.j       0x3a96                          ; -> 0x3a96
  03b36:  bd46       c.li      a3, 0xf
  03b38:  638cd704   beq       a5,a3, 0x3b90                   ; -> 0x3b90
  03b3c:  ad46       c.li      a3, 0xb
  03b3e:  e38fd7fc   beq       a5,a3, 0x3b1c                   ; -> 0x3b1c
  03b42:  2684       c.mv      s0, s1
  03b44:  5287       c.mv      a4, s4
  03b46:  e1bf       c.j       0x3b1e                          ; -> 0x3b1e
  03b48:  4a86       c.mv      a2, s2
  03b4a:  09bf       c.j       0x3a5c                          ; -> 0x3a5c
  03b4c:  21c3       c.beqz    a4, 0x3b8c                      ; -> 0x3b8c
  03b4e:  9957       c.li      a5, -0x1a
  03b50:  e340f7fe   blt       a4,a5, 0x3b30                   ; -> 0x3b30
  03b54:  8547       c.li      a5, 1
  03b56:  998f       c.sub     a5, a4
  03b58:  1306e609   addi      a2, a2, 0x9e
  03b5c:  b357f400   srl       a5, s0, a5
  03b60:  3314c400   sll       s0, s0, a2
  03b64:  33348000   snez      s0, s0
  03b68:  c18f       c.or      a5, s0
  03b6a:  13f77700   andi      a4, a5, 7
  03b6e:  19c7       c.beqz    a4, 0x3b7c                      ; -> 0x3b7c
  03b70:  13f7f700   andi      a4, a5, 0xf
  03b74:  9146       c.li      a3, 4
  03b76:  6303d700   beq       a4,a3, 0x3b7c                   ; -> 0x3b7c
  03b7a:  b697       c.add     a5, a3
  03b7c:  13975700   slli      a4, a5, 5
  03b80:  8d83       c.srli    a5, 3
  03b82:  e35807fa   bgez      a4, 0x3b32                      ; -> 0x3b32
  03b86:  8147       c.li      a5, 0
  03b88:  0547       c.li      a4, 1
  03b8a:  31b7       c.j       0x3a96                          ; -> 0x3a96
  03b8c:  8547       c.li      a5, 1
  03b8e:  e9b7       c.j       0x3b58                          ; -> 0x3b58
  03b90:  b7074000   lui       a5, 0x400                       ; 0x00400000
  03b94:  1307f00f   addi      a4, zero, 0xff
  03b98:  8149       c.li      s3, 0
  03b9a:  f5bd       c.j       0x3a96                          ; -> 0x3a96
  03b9c:  8147       c.li      a5, 0
  03b9e:  1307f00f   addi      a4, zero, 0xff
  03ba2:  d5bd       c.j       0x3a96                          ; -> 0x3a96

__subsf3:
  03ba4:  37078000   lui       a4, 0x800                       ; 0x00800000
  03ba8:  7d17       c.addi    a4, -1                          ; = 0x007FFFFF
  03baa:  93d67501   srli      a3, a1, 0x17
  03bae:  b377a700   and       a5, a4, a0
  03bb2:  93f6f60f   andi      a3, a3, 0xff
  03bb6:  6d8f       c.and     a4, a1
  03bb8:  4111       c.addi    sp, -0x10
  03bba:  0e07       c.slli    a4, 3
  03bbc:  138616f0   addi      a2, a3, -0xff
  03bc0:  22c4       c.swsp    s0, 8(sp)
  03bc2:  26c2       c.swsp    s1, 4(sp)
  03bc4:  13547501   srli      s0, a0, 0x17
  03bc8:  9354f501   srli      s1, a0, 0x1f
  03bcc:  3336c000   snez      a2, a2
  03bd0:  13351700   seqz      a0, a4
  03bd4:  498e       c.or      a2, a0
  03bd6:  fd81       c.srli    a1, 0x1f
  03bd8:  1374f40f   andi      s0, s0, 0xff
  03bdc:  b18d       c.xor     a1, a2
  03bde:  06c6       c.swsp    ra, 0xc(sp)
  03be0:  4ac0       c.swsp    s2, 0(sp)
  03be2:  8e07       c.slli    a5, 3
  03be4:  3306d440   sub       a2, s0, a3
  03be8:  639c9514   bne       a1,s1, 0x3d40                   ; -> 0x3d40
  03bec:  6359c006   blez      a2, 0x3c5e                      ; -> 0x3c5e
  03bf0:  1305f00f   addi      a0, zero, 0xff
  03bf4:  89ee       c.bnez    a3, 0x3c0e                      ; -> 0x3c0e
  03bf6:  09cb       c.beqz    a4, 0x3c08                      ; -> 0x3c08
  03bf8:  9305f6ff   addi      a1, a2, -1
  03bfc:  81e5       c.bnez    a1, 0x3c04                      ; -> 0x3c04
  03bfe:  ba97       c.add     a5, a4
  03c00:  0544       c.li      s0, 1
  03c02:  25a8       c.j       0x3c3a                          ; -> 0x3c3a
  03c04:  631ba600   bne       a2,a0, 0x3c1a                   ; -> 0x3c1a
  03c08:  3284       c.mv      s0, a2
  03c0a:  3e87       c.mv      a4, a5
  03c0c:  69ac       c.j       0x3ea6                          ; -> 0x3ea6
  03c0e:  e30ea4fe   beq       s0,a0, 0x3c0a                   ; -> 0x3c0a
  03c12:  b7060004   lui       a3, 0x4000                      ; 0x04000000
  03c16:  558f       c.or      a4, a3
  03c18:  b285       c.mv      a1, a2
  03c1a:  6d46       c.li      a2, 0x1b
  03c1c:  8546       c.li      a3, 1
  03c1e:  634db600   blt       a2,a1, 0x3c38                   ; -> 0x3c38
  03c22:  93060002   addi      a3, zero, 0x20
  03c26:  8d8e       c.sub     a3, a1
  03c28:  3356b700   srl       a2, a4, a1
  03c2c:  3317d700   sll       a4, a4, a3
  03c30:  3337e000   snez      a4, a4
  03c34:  b366e600   or        a3, a2, a4
  03c38:  b697       c.add     a5, a3
  03c3a:  13975700   slli      a4, a5, 5
  03c3e:  6359070c   bgez      a4, 0x3d10                      ; -> 0x3d10
  03c42:  0504       c.addi    s0, 1
  03c44:  1307f00f   addi      a4, zero, 0xff
  03c48:  630de426   beq       s0,a4, 0x3ec2                   ; -> 0x3ec2
  03c4c:  b706007e   lui       a3, 0x7e000                     ; 0x7E000000
  03c50:  13d71700   srli      a4, a5, 1
  03c54:  fd16       c.addi    a3, -1                          ; = 0x7DFFFFFF
  03c56:  758f       c.and     a4, a3
  03c58:  858b       c.andi    a5, 1
  03c5a:  d98f       c.or      a5, a4
  03c5c:  55a8       c.j       0x3d10                          ; -> 0x3d10
  03c5e:  29ca       c.beqz    a2, 0x3cb0                      ; -> 0x3cb0
  03c60:  33868640   sub       a2, a3, s0
  03c64:  1305f00f   addi      a0, zero, 0xff
  03c68:  19e8       c.bnez    s0, 0x3c7e                      ; -> 0x3c7e
  03c6a:  638d0722   beqz      a5, 0x3ea4                      ; -> 0x3ea4
  03c6e:  9305f6ff   addi      a1, a2, -1
  03c72:  d1d5       c.beqz    a1, 0x3bfe                      ; -> 0x3bfe
  03c74:  631ba600   bne       a2,a0, 0x3c8a                   ; -> 0x3c8a
  03c78:  1304f00f   addi      s0, zero, 0xff
  03c7c:  2da4       c.j       0x3ea6                          ; -> 0x3ea6
  03c7e:  e38da6fe   beq       a3,a0, 0x3c78                   ; -> 0x3c78
  03c82:  b7050004   lui       a1, 0x4000                      ; 0x04000000
  03c86:  cd8f       c.or      a5, a1
  03c88:  b285       c.mv      a1, a2
  03c8a:  6d45       c.li      a0, 0x1b
  03c8c:  0546       c.li      a2, 1
  03c8e:  634db500   blt       a0,a1, 0x3ca8                   ; -> 0x3ca8
  03c92:  13060002   addi      a2, zero, 0x20
  03c96:  0d8e       c.sub     a2, a1
  03c98:  33d5b700   srl       a0, a5, a1
  03c9c:  b397c700   sll       a5, a5, a2
  03ca0:  b337f000   snez      a5, a5
  03ca4:  3366f500   or        a2, a0, a5
  03ca8:  b307e600   add       a5, a2, a4
  03cac:  3684       c.mv      s0, a3
  03cae:  71b7       c.j       0x3c3a                          ; -> 0x3c3a
  03cb0:  93061400   addi      a3, s0, 1
  03cb4:  13f6e60f   andi      a2, a3, 0xfe
  03cb8:  21e6       c.bnez    a2, 0x3d00                      ; -> 0x3d00
  03cba:  15ec       c.bnez    s0, 0x3cf6                      ; -> 0x3cf6
  03cbc:  6382071e   beqz      a5, 0x3ea0                      ; -> 0x3ea0
  03cc0:  2dc3       c.beqz    a4, 0x3d22                      ; -> 0x3d22
  03cc2:  3e97       c.add     a4, a5
  03cc4:  93175700   slli      a5, a4, 5
  03cc8:  63df071c   bgez      a5, 0x3ea6                      ; -> 0x3ea6
  03ccc:  b707801f   lui       a5, 0x1f800                     ; 0x1F800000
  03cd0:  0d83       c.srli    a4, 3
  03cd2:  fd17       c.addi    a5, -1                          ; = 0x1F7FFFFF
  03cd4:  f98f       c.and     a5, a4
  03cd6:  0544       c.li      s0, 1
  03cd8:  1374f40f   andi      s0, s0, 0xff
  03cdc:  a607       c.slli    a5, 9
  03cde:  5e04       c.slli    s0, 0x17
  03ce0:  a583       c.srli    a5, 9
  03ce2:  5d8c       c.or      s0, a5
  03ce4:  1395f401   slli      a0, s1, 0x1f
  03ce8:  b240       c.lwsp    ra, 0xc(sp)
  03cea:  418d       c.or      a0, s0
  03cec:  2244       c.lwsp    s0, 8(sp)
  03cee:  9244       c.lwsp    s1, 4(sp)
  03cf0:  0249       c.lwsp    s2, 0(sp)
  03cf2:  4101       c.addi    sp, 0x10
  03cf4:  8280       c.jr      ra
  03cf6:  c9d3       c.beqz    a5, 0x3c78                      ; -> 0x3c78
  03cf8:  63150714   bnez      a4, 0x3e42                      ; -> 0x3e42
  03cfc:  3e87       c.mv      a4, a5
  03cfe:  adbf       c.j       0x3c78                          ; -> 0x3c78
  03d00:  1306f00f   addi      a2, zero, 0xff
  03d04:  638ec61a   beq       a3,a2, 0x3ec0                   ; -> 0x3ec0
  03d08:  3e97       c.add     a4, a5
  03d0a:  93571700   srli      a5, a4, 1
  03d0e:  3684       c.mv      s0, a3
  03d10:  13f77700   andi      a4, a5, 7
  03d14:  19c7       c.beqz    a4, 0x3d22                      ; -> 0x3d22
  03d16:  13f7f700   andi      a4, a5, 0xf
  03d1a:  9146       c.li      a3, 4
  03d1c:  6303d700   beq       a4,a3, 0x3d22                   ; -> 0x3d22
  03d20:  b697       c.add     a5, a3
  03d22:  13975700   slli      a4, a5, 5
  03d26:  e35207ee   bgez      a4, 0x3c0a                      ; -> 0x3c0a
  03d2a:  0504       c.addi    s0, 1
  03d2c:  1307f00f   addi      a4, zero, 0xff
  03d30:  6309e418   beq       s0,a4, 0x3ec2                   ; -> 0x3ec2
  03d34:  3707801f   lui       a4, 0x1f800                     ; 0x1F800000
  03d38:  8d83       c.srli    a5, 3
  03d3a:  7d17       c.addi    a4, -1                          ; = 0x1F7FFFFF
  03d3c:  f98f       c.and     a5, a4
  03d3e:  69bf       c.j       0x3cd8                          ; -> 0x3cd8
  03d40:  6352c006   blez      a2, 0x3da4                      ; -> 0x3da4
  03d44:  b9e6       c.bnez    a3, 0x3d92                      ; -> 0x3d92
  03d46:  e30107ec   beqz      a4, 0x3c08                      ; -> 0x3c08
  03d4a:  9305f6ff   addi      a1, a2, -1
  03d4e:  81e5       c.bnez    a1, 0x3d56                      ; -> 0x3d56
  03d50:  998f       c.sub     a5, a4
  03d52:  0544       c.li      s0, 1
  03d54:  2da0       c.j       0x3d7e                          ; -> 0x3d7e
  03d56:  9306f00f   addi      a3, zero, 0xff
  03d5a:  e307d6ea   beq       a2,a3, 0x3c08                   ; -> 0x3c08
  03d5e:  6d46       c.li      a2, 0x1b
  03d60:  8546       c.li      a3, 1
  03d62:  634db600   blt       a2,a1, 0x3d7c                   ; -> 0x3d7c
  03d66:  93060002   addi      a3, zero, 0x20
  03d6a:  8d8e       c.sub     a3, a1
  03d6c:  3356b700   srl       a2, a4, a1
  03d70:  3317d700   sll       a4, a4, a3
  03d74:  3337e000   snez      a4, a4
  03d78:  b366e600   or        a3, a2, a4
  03d7c:  958f       c.sub     a5, a3
  03d7e:  13975700   slli      a4, a5, 5
  03d82:  e35707f8   bgez      a4, 0x3d10                      ; -> 0x3d10
  03d86:  37090004   lui       s2, 0x4000                      ; 0x04000000
  03d8a:  7d19       c.addi    s2, -1                          ; = 0x03FFFFFF
  03d8c:  33f92701   and       s2, a5, s2
  03d90:  c1a8       c.j       0x3e60                          ; -> 0x3e60
  03d92:  9306f00f   addi      a3, zero, 0xff
  03d96:  e30ad4e6   beq       s0,a3, 0x3c0a                   ; -> 0x3c0a
  03d9a:  b7060004   lui       a3, 0x4000                      ; 0x04000000
  03d9e:  558f       c.or      a4, a3
  03da0:  b285       c.mv      a1, a2
  03da2:  75bf       c.j       0x3d5e                          ; -> 0x3d5e
  03da4:  31ce       c.beqz    a2, 0x3e00                      ; -> 0x3e00
  03da6:  33868640   sub       a2, a3, s0
  03daa:  19ec       c.bnez    s0, 0x3dc8                      ; -> 0x3dc8
  03dac:  81cf       c.beqz    a5, 0x3dc4                      ; -> 0x3dc4
  03dae:  1305f6ff   addi      a0, a2, -1
  03db2:  09e5       c.bnez    a0, 0x3dbc                      ; -> 0x3dbc
  03db4:  b307f740   sub       a5, a4, a5
  03db8:  ae84       c.mv      s1, a1
  03dba:  61bf       c.j       0x3d52                          ; -> 0x3d52
  03dbc:  1308f00f   addi      a6, zero, 0xff
  03dc0:  631c0601   bne       a2,a6, 0x3dd8                   ; -> 0x3dd8
  03dc4:  3284       c.mv      s0, a2
  03dc6:  b9a0       c.j       0x3e14                          ; -> 0x3e14
  03dc8:  1305f00f   addi      a0, zero, 0xff
  03dcc:  6388a60e   beq       a3,a0, 0x3ebc                   ; -> 0x3ebc
  03dd0:  37050004   lui       a0, 0x4000                      ; 0x04000000
  03dd4:  c98f       c.or      a5, a0
  03dd6:  3285       c.mv      a0, a2
  03dd8:  6d48       c.li      a6, 0x1b
  03dda:  0546       c.li      a2, 1
  03ddc:  634da800   blt       a6,a0, 0x3df6                   ; -> 0x3df6
  03de0:  13060002   addi      a2, zero, 0x20
  03de4:  098e       c.sub     a2, a0
  03de6:  33d8a700   srl       a6, a5, a0
  03dea:  b397c700   sll       a5, a5, a2
  03dee:  b337f000   snez      a5, a5
  03df2:  3366f800   or        a2, a6, a5
  03df6:  b307c740   sub       a5, a4, a2
  03dfa:  3684       c.mv      s0, a3
  03dfc:  ae84       c.mv      s1, a1
  03dfe:  41b7       c.j       0x3d7e                          ; -> 0x3d7e
  03e00:  93061400   addi      a3, s0, 1
  03e04:  93f6e60f   andi      a3, a3, 0xfe
  03e08:  b9e2       c.bnez    a3, 0x3e4e                      ; -> 0x3e4e
  03e0a:  15e8       c.bnez    s0, 0x3e3e                      ; -> 0x3e3e
  03e0c:  91e7       c.bnez    a5, 0x3e18                      ; -> 0x3e18
  03e0e:  8144       c.li      s1, 0
  03e10:  e30407ec   beqz      a4, 0x3cd8                      ; -> 0x3cd8
  03e14:  ae84       c.mv      s1, a1
  03e16:  41a8       c.j       0x3ea6                          ; -> 0x3ea6
  03e18:  09d7       c.beqz    a4, 0x3d22                      ; -> 0x3d22
  03e1a:  b386e740   sub       a3, a5, a4
  03e1e:  13965600   slli      a2, a3, 5
  03e22:  63590600   bgez      a2, 0x3e34                      ; -> 0x3e34
  03e26:  b307f740   sub       a5, a4, a5
  03e2a:  ae84       c.mv      s1, a1
  03e2c:  0144       c.li      s0, 0
  03e2e:  e38507ea   beqz      a5, 0x3cd8                      ; -> 0x3cd8
  03e32:  f9bd       c.j       0x3d10                          ; -> 0x3d10
  03e34:  3687       c.mv      a4, a3
  03e36:  a5ea       c.bnez    a3, 0x3ea6                      ; -> 0x3ea6
  03e38:  8147       c.li      a5, 0
  03e3a:  8144       c.li      s1, 0
  03e3c:  71bd       c.j       0x3cd8                          ; -> 0x3cd8
  03e3e:  e39d07ea   bnez      a5, 0x3cf8                      ; -> 0x3cf8
  03e42:  8144       c.li      s1, 0
  03e44:  1304f00f   addi      s0, zero, 0xff
  03e48:  b7074000   lui       a5, 0x400                       ; 0x00400000
  03e4c:  71b5       c.j       0x3cd8                          ; -> 0x3cd8
  03e4e:  3389e740   sub       s2, a5, a4
  03e52:  93165900   slli      a3, s2, 5
  03e56:  63da0602   bgez      a3, 0x3e8a                      ; -> 0x3e8a
  03e5a:  3309f740   sub       s2, a4, a5
  03e5e:  ae84       c.mv      s1, a1
  03e60:  4a85       c.mv      a0, s2
  03e62:  192c       c.jal     0x4078                          ; -> __clzsi2
  03e64:  6d15       c.addi    a0, -5
  03e66:  3319a900   sll       s2, s2, a0
  03e6a:  63448502   blt       a0,s0, 0x3e92                   ; -> 0x3e92
  03e6e:  018d       c.sub     a0, s0
  03e70:  0505       c.addi    a0, 1
  03e72:  13070002   addi      a4, zero, 0x20
  03e76:  098f       c.sub     a4, a0
  03e78:  b357a900   srl       a5, s2, a0
  03e7c:  3319e900   sll       s2, s2, a4
  03e80:  33392001   snez      s2, s2
  03e84:  b3e72701   or        a5, a5, s2
  03e88:  55b7       c.j       0x3e2c                          ; -> 0x3e2c
  03e8a:  e31b09fc   bnez      s2, 0x3e60                      ; -> 0x3e60
  03e8e:  0144       c.li      s0, 0
  03e90:  65b7       c.j       0x3e38                          ; -> 0x3e38
  03e92:  b70700fc   lui       a5, 0xfc000                     ; 0xFC000000
  03e96:  fd17       c.addi    a5, -1                          ; = 0xFBFFFFFF
  03e98:  098c       c.sub     s0, a0
  03e9a:  b377f900   and       a5, s2, a5
  03e9e:  8dbd       c.j       0x3d10                          ; -> 0x3d10
  03ea0:  ba87       c.mv      a5, a4
  03ea2:  69b7       c.j       0x3e2c                          ; -> 0x3e2c
  03ea4:  3284       c.mv      s0, a2
  03ea6:  93573700   srli      a5, a4, 3
  03eaa:  1307f00f   addi      a4, zero, 0xff
  03eae:  e315e4e2   bne       s0,a4, 0x3cd8                   ; -> 0x3cd8
  03eb2:  e38307e2   beqz      a5, 0x3cd8                      ; -> 0x3cd8
  03eb6:  b7074000   lui       a5, 0x400                       ; 0x00400000
  03eba:  41b7       c.j       0x3e3a                          ; -> 0x3e3a
  03ebc:  3684       c.mv      s0, a3
  03ebe:  99bf       c.j       0x3e14                          ; -> 0x3e14
  03ec0:  3684       c.mv      s0, a3
  03ec2:  8147       c.li      a5, 0
  03ec4:  11bd       c.j       0x3cd8                          ; -> 0x3cd8

__fixsfsi:
  03ec6:  37068000   lui       a2, 0x800                       ; 0x00800000
  03eca:  13577501   srli      a4, a0, 0x17
  03ece:  9307f6ff   addi      a5, a2, -1                      ; = 0x007FFFFF
  03ed2:  1377f70f   andi      a4, a4, 0xff
  03ed6:  9305e007   addi      a1, zero, 0x7e
  03eda:  e98f       c.and     a5, a0
  03edc:  9356f501   srli      a3, a0, 0x1f
  03ee0:  63dfe502   bge       a1,a4, 0x3f1e                   ; -> 0x3f1e
  03ee4:  9305d009   addi      a1, zero, 0x9d
  03ee8:  63d7e500   bge       a1,a4, 0x3ef6                   ; -> 0x3ef6
  03eec:  37050080   lui       a0, 0x80000                     ; 0x80000000
  03ef0:  7d15       c.addi    a0, -1                          ; = 0x7FFFFFFF
  03ef2:  3695       c.add     a0, a3
  03ef4:  8280       c.jr      ra
  03ef6:  33e5c700   or        a0, a5, a2
  03efa:  93075009   addi      a5, zero, 0x95
  03efe:  63dae700   bge       a5,a4, 0x3f12                   ; -> 0x3f12
  03f02:  1307a7f6   addi      a4, a4, -0x96
  03f06:  3315e500   sll       a0, a0, a4
  03f0a:  99ca       c.beqz    a3, 0x3f20                      ; -> 0x3f20
  03f0c:  3305a040   neg       a0, a0
  03f10:  8280       c.jr      ra
  03f12:  93076009   addi      a5, zero, 0x96
  03f16:  998f       c.sub     a5, a4
  03f18:  3355f500   srl       a0, a0, a5
  03f1c:  fdb7       c.j       0x3f0a                          ; -> 0x3f0a
  03f1e:  0145       c.li      a0, 0
  03f20:  8280       c.jr      ra

__floatsisf:
  03f22:  4111       c.addi    sp, -0x10
  03f24:  06c6       c.swsp    ra, 0xc(sp)
  03f26:  22c4       c.swsp    s0, 8(sp)
  03f28:  26c2       c.swsp    s1, 4(sp)
  03f2a:  5dc1       c.beqz    a0, 0x3fd0                      ; -> 0x3fd0
  03f2c:  9357f541   srai      a5, a0, 0x1f
  03f30:  33c4a700   xor       s0, a5, a0
  03f34:  1d8c       c.sub     s0, a5
  03f36:  9354f501   srli      s1, a0, 0x1f
  03f3a:  2285       c.mv      a0, s0
  03f3c:  352a       c.jal     0x4078                          ; -> __clzsi2
  03f3e:  9307e009   addi      a5, zero, 0x9e
  03f42:  aa86       c.mv      a3, a0
  03f44:  3385a740   sub       a0, a5, a0
  03f48:  9d47       c.li      a5, 7
  03f4a:  63d3d702   bge       a5,a3, 0x3f70                   ; -> 0x3f70
  03f4e:  a147       c.li      a5, 8
  03f50:  6383f608   beq       a3,a5, 0x3fd6                   ; -> 0x3fd6
  03f54:  e116       c.addi    a3, -8
  03f56:  3314d400   sll       s0, s0, a3
  03f5a:  2604       c.slli    s0, 9
  03f5c:  2580       c.srli    s0, 9
  03f5e:  5e05       c.slli    a0, 0x17
  03f60:  b240       c.lwsp    ra, 0xc(sp)
  03f62:  418d       c.or      a0, s0
  03f64:  2244       c.lwsp    s0, 8(sp)
  03f66:  fe04       c.slli    s1, 0x1f
  03f68:  458d       c.or      a0, s1
  03f6a:  9244       c.lwsp    s1, 4(sp)
  03f6c:  4101       c.addi    sp, 0x10
  03f6e:  8280       c.jr      ra
  03f70:  9147       c.li      a5, 4
  03f72:  1547       c.li      a4, 5
  03f74:  63c7d704   blt       a5,a3, 0x3fc2                   ; -> 0x3fc2
  03f78:  9387b601   addi      a5, a3, 0x1b
  03f7c:  b317f400   sll       a5, s0, a5
  03f80:  158f       c.sub     a4, a3
  03f82:  b337f000   snez      a5, a5
  03f86:  3354e400   srl       s0, s0, a4
  03f8a:  5d8c       c.or      s0, a5
  03f8c:  370700fc   lui       a4, 0xfc000                     ; 0xFC000000
  03f90:  7d17       c.addi    a4, -1                          ; = 0xFBFFFFFF
  03f92:  93777400   andi      a5, s0, 7
  03f96:  618f       c.and     a4, s0
  03f98:  95c3       c.beqz    a5, 0x3fbc                      ; -> 0x3fbc
  03f9a:  3d88       c.andi    s0, 0xf
  03f9c:  9147       c.li      a5, 4
  03f9e:  630ff400   beq       s0,a5, 0x3fbc                   ; -> 0x3fbc
  03fa2:  3e97       c.add     a4, a5
  03fa4:  93175700   slli      a5, a4, 5
  03fa8:  63da0700   bgez      a5, 0x3fbc                      ; -> 0x3fbc
  03fac:  b70700fc   lui       a5, 0xfc000                     ; 0xFC000000
  03fb0:  fd17       c.addi    a5, -1                          ; = 0xFBFFFFFF
  03fb2:  7d8f       c.and     a4, a5
  03fb4:  9307f009   addi      a5, zero, 0x9f
  03fb8:  3385d740   sub       a0, a5, a3
  03fbc:  13543700   srli      s0, a4, 3
  03fc0:  69bf       c.j       0x3f5a                          ; -> 0x3f5a
  03fc2:  e385e6fc   beq       a3,a4, 0x3f8c                   ; -> 0x3f8c
  03fc6:  9387b6ff   addi      a5, a3, -5
  03fca:  3314f400   sll       s0, s0, a5
  03fce:  7dbf       c.j       0x3f8c                          ; -> 0x3f8c
  03fd0:  8144       c.li      s1, 0
  03fd2:  0144       c.li      s0, 0
  03fd4:  59b7       c.j       0x3f5a                          ; -> 0x3f5a
  03fd6:  13056009   addi      a0, zero, 0x96
  03fda:  41b7       c.j       0x3f5a                          ; -> 0x3f5a

__floatunsisf:
  03fdc:  4111       c.addi    sp, -0x10
  03fde:  22c4       c.swsp    s0, 8(sp)
  03fe0:  06c6       c.swsp    ra, 0xc(sp)
  03fe2:  2a84       c.mv      s0, a0
  03fe4:  0147       c.li      a4, 0
  03fe6:  11cd       c.beqz    a0, 0x4002                      ; -> 0x4002
  03fe8:  4128       c.jal     0x4078                          ; -> __clzsi2
  03fea:  1307e009   addi      a4, zero, 0x9e
  03fee:  9d47       c.li      a5, 7
  03ff0:  098f       c.sub     a4, a0
  03ff2:  63d1a702   bge       a5,a0, 0x4014                   ; -> 0x4014
  03ff6:  a147       c.li      a5, 8
  03ff8:  630df506   beq       a0,a5, 0x4072                   ; -> 0x4072
  03ffc:  6115       c.addi    a0, -8
  03ffe:  3314a400   sll       s0, s0, a0
  04002:  2604       c.slli    s0, 9
  04004:  2580       c.srli    s0, 9
  04006:  13157701   slli      a0, a4, 0x17
  0400a:  b240       c.lwsp    ra, 0xc(sp)
  0400c:  418d       c.or      a0, s0
  0400e:  2244       c.lwsp    s0, 8(sp)
  04010:  4101       c.addi    sp, 0x10
  04012:  8280       c.jr      ra
  04014:  9147       c.li      a5, 4
  04016:  9546       c.li      a3, 5
  04018:  63c6a704   blt       a5,a0, 0x4064                   ; -> 0x4064
  0401c:  9307b501   addi      a5, a0, 0x1b
  04020:  b317f400   sll       a5, s0, a5
  04024:  898e       c.sub     a3, a0
  04026:  b337f000   snez      a5, a5
  0402a:  3354d400   srl       s0, s0, a3
  0402e:  5d8c       c.or      s0, a5
  04030:  b70700fc   lui       a5, 0xfc000                     ; 0xFC000000
  04034:  fd17       c.addi    a5, -1                          ; = 0xFBFFFFFF
  04036:  93767400   andi      a3, s0, 7
  0403a:  e18f       c.and     a5, s0
  0403c:  8dc2       c.beqz    a3, 0x405e                      ; -> 0x405e
  0403e:  3d88       c.andi    s0, 0xf
  04040:  9146       c.li      a3, 4
  04042:  630ed400   beq       s0,a3, 0x405e                   ; -> 0x405e
  04046:  b697       c.add     a5, a3
  04048:  93965700   slli      a3, a5, 5
  0404c:  63d90600   bgez      a3, 0x405e                      ; -> 0x405e
  04050:  370700fc   lui       a4, 0xfc000                     ; 0xFC000000
  04054:  7d17       c.addi    a4, -1                          ; = 0xFBFFFFFF
  04056:  f98f       c.and     a5, a4
  04058:  1307f009   addi      a4, zero, 0x9f
  0405c:  098f       c.sub     a4, a0
  0405e:  13d43700   srli      s0, a5, 3
  04062:  45b7       c.j       0x4002                          ; -> 0x4002
  04064:  e306d5fc   beq       a0,a3, 0x4030                   ; -> 0x4030
  04068:  9307b5ff   addi      a5, a0, -5
  0406c:  3314f400   sll       s0, s0, a5
  04070:  c1b7       c.j       0x4030                          ; -> 0x4030
  04072:  13076009   addi      a4, zero, 0x96
  04076:  71b7       c.j       0x4002                          ; -> 0x4002

__clzsi2:
  04078:  c167       c.lui     a5, 0x10                        ; 0x00010000
  0407a:  6374f502   bgeu      a0,a5, 0x40a2                   ; -> 0x40a2
  0407e:  93370510   sltiu     a5, a0, 0x100
  04082:  93b71700   seqz      a5, a5
  04086:  8e07       c.slli    a5, 3
  04088:  1967       c.lui     a4, 6                           ; 0x00006000
  0408a:  3355f500   srl       a0, a0, a5
  0408e:  1307c78a   addi      a4, a4, -0x754                  ; = 0x000058AC
  04092:  2a97       c.add     a4, a0
  04094:  0823       xw.c.lbu  a0, 0x0(a4)
  04096:  93060002   addi      a3, zero, 0x20
  0409a:  9d8e       c.sub     a3, a5
  0409c:  3385a640   sub       a0, a3, a0
  040a0:  8280       c.jr      ra
  040a2:  37070001   lui       a4, 0x1000                      ; 0x01000000
  040a6:  e147       c.li      a5, 0x18
  040a8:  e370e5fe   bgeu      a0,a4, 0x4088                   ; -> 0x4088
  040ac:  c147       c.li      a5, 0x10
  040ae:  e9bf       c.j       0x4088                          ; -> 0x4088
