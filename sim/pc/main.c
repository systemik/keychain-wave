/* Key-chain PC simulator (Windows / macOS / Linux, SDL2).
 * Runs the portable firmware code (firmware/app) on the simulated HAL (sim/common) and draws the
 * key-chain. See sim/README.md for controls and build instructions.
 *
 * Usage: keychain_sim [--no-accel] [--speed X]
 */
#define SDL_MAIN_HANDLED
#include <SDL.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "sim_hal.h"

#define WIN_W 720
#define WIN_H 720
#define FLASH_FILE "keychain_sim_flash.bin"

static const char *MODE_NAMES[] = { "HEART", "WATER", "LOVE", "SAND", "PONG", "MAZE" };
static const char *HEART_STATES[] = { "heartbeat", "crumbling", "reassembling" };

typedef struct { Uint8 r, g, b; const char *name; } led_color_t;
static const led_color_t COLORS[] = {
    { 255, 40, 50, "red" }, { 255, 255, 255, "white" }, { 40, 140, 255, "blue" },
    { 60, 255, 90, "green" }, { 255, 170, 30, "amber" },
};
static int color_idx;

/* ---- flash persistence (mode survives restarts, like the real flash page) ----------- */
static void flash_load(void)
{
    FILE *f = fopen(FLASH_FILE, "rb");
    if (!f) return;
    if (fread(g_sim.nvm, sizeof g_sim.nvm, 1, f) == 1) g_sim.nvm_valid = true;
    fclose(f);
}

static void flash_save_if_changed(void)
{
    static uint32_t saved[3];
    static bool have;
    if (!g_sim.nvm_valid || (have && !memcmp(saved, g_sim.nvm, sizeof saved))) return;
    FILE *f = fopen(FLASH_FILE, "wb");
    if (!f) return;
    fwrite(g_sim.nvm, sizeof g_sim.nvm, 1, f);
    fclose(f);
    memcpy(saved, g_sim.nvm, sizeof saved);
    have = true;
}

/* ---- drawing helpers ---------------------------------------------------------------- */
typedef struct { float cx, cy, c, s, sy; } xform_t;   /* rotation + pitch foreshortening */

static SDL_FPoint to_screen(const xform_t *t, float lx, float ly)   /* ly: up = positive */
{
    float x = lx, y = -ly * t->sy;
    SDL_FPoint p = { t->cx + x * t->c - y * t->s, t->cy + x * t->s + y * t->c };
    return p;
}

static void fill_polygon(SDL_Renderer *r, const SDL_FPoint *pts, int n, SDL_Color col)
{
    SDL_Vertex v[64];
    int idx[3 * 62], k = 0;
    if (n > 63) n = 63;
    SDL_FPoint c = { 0, 0 };
    for (int i = 0; i < n; i++) { c.x += pts[i].x / n; c.y += pts[i].y / n; }
    v[0].position = c; v[0].color = col;
    for (int i = 0; i < n; i++) { v[i + 1].position = pts[i]; v[i + 1].color = col; }
    for (int i = 0; i < n; i++) { idx[k++] = 0; idx[k++] = 1 + i; idx[k++] = 1 + (i + 1) % n; }
    SDL_RenderGeometry(r, NULL, v, n + 1, idx, k);
}

static void disc(SDL_Renderer *r, const xform_t *t, float lx, float ly, float rad, SDL_Color col)
{
    SDL_FPoint pts[16];
    for (int i = 0; i < 16; i++) {
        float a = i * 6.2831853f / 16;
        pts[i] = to_screen(t, lx + rad * cosf(a), ly + rad * sinf(a));
    }
    fill_polygon(r, pts, 16, col);
}

static void rounded_rect(SDL_Renderer *r, const xform_t *t, float w, float h, float rad, SDL_Color col)
{
    SDL_FPoint pts[40];
    const float cx[4] = { w / 2 - rad, -w / 2 + rad, -w / 2 + rad, w / 2 - rad };
    const float cy[4] = { h / 2 - rad, h / 2 - rad, -h / 2 + rad, -h / 2 + rad };
    int n = 0;
    for (int q = 0; q < 4; q++)
        for (int i = 0; i < 10; i++) {
            float a = (q * 90 + i * 10) * 0.017453293f;
            pts[n++] = to_screen(t, cx[q] + rad * cosf(a), cy[q] + rad * sinf(a));
        }
    fill_polygon(r, pts, n, col);
}

static void draw_device(SDL_Renderer *r, float shake_px)
{
    const float pitch = g_sim.pitch_deg * 0.017453293f, roll = g_sim.roll_deg * 0.017453293f;
    xform_t t = { WIN_W / 2.0f + shake_px, WIN_H / 2.0f + 20, cosf(roll), sinf(roll), cosf(pitch) };
    const float pitch_px = 26.0f;                          /* LED pitch on screen */
    const float w = KC_W * pitch_px + 70, h = KC_H * pitch_px + 70;
    const led_color_t *lc = &COLORS[color_idx];

    /* key ring and body */
    disc(r, &t, 0, h / 2 + 28, 26, (SDL_Color){ 150, 150, 160, 255 });
    disc(r, &t, 0, h / 2 + 28, 18, (SDL_Color){ 24, 24, 30, 255 });
    rounded_rect(r, &t, w + 8, h + 8, 34, (SDL_Color){ 70, 70, 80, 255 });
    rounded_rect(r, &t, w, h, 30, (SDL_Color){ 18, 18, 22, 255 });

    for (int x = 0; x < KC_W; x++)
        for (int y = 0; y < KC_H; y++) {
            float lx = (x - (KC_W - 1) / 2.0f) * pitch_px, ly = (y - (KC_H - 1) / 2.0f) * pitch_px;
            if (g_sim.fb[x * KC_H + y]) {
                disc(r, &t, lx, ly, pitch_px * 0.62f, (SDL_Color){ lc->r, lc->g, lc->b, 50 });
                disc(r, &t, lx, ly, pitch_px * 0.34f, (SDL_Color){ lc->r, lc->g, lc->b, 255 });
                disc(r, &t, lx, ly, pitch_px * 0.16f, (SDL_Color){ 255, 255, 255, 200 });
            } else {
                disc(r, &t, lx, ly, pitch_px * 0.30f, (SDL_Color){ 44, 44, 52, 255 });
            }
        }
}

/* small bar at the top: idle time until sleep (green -> red) and shake progress */
static void draw_hud(SDL_Renderer *r)
{
    kc_status_t s = kc_status();
    float idle = g_sim.asleep ? 1.0f : (float)s.idle_ms / s.idle_limit_ms;
    if (idle > 1) idle = 1;
    SDL_SetRenderDrawColor(r, 50, 50, 60, 255);
    SDL_FRect bg = { 20, 16, WIN_W - 40, 10 };
    SDL_RenderFillRectF(r, &bg);
    SDL_SetRenderDrawColor(r, (Uint8)(60 + 195 * idle), (Uint8)(200 - 150 * idle), 70, 255);
    SDL_FRect fg = { 20, 16, (WIN_W - 40) * idle, 10 };
    SDL_RenderFillRectF(r, &fg);
    for (int i = 0; i < KC_SHAKE_JOLTS; i++) {
        SDL_SetRenderDrawColor(r, i < s.shake_count ? 255 : 60, i < s.shake_count ? 210 : 60, 60, 255);
        SDL_FRect b = { 20 + i * 22.0f, 34, 16, 16 };
        SDL_RenderFillRectF(r, &b);
    }
}

static void update_title(SDL_Window *win)
{
    static char last[256];
    char buf[256];
    kc_status_t s = kc_status();
    if (g_sim.error_screen)
        snprintf(buf, sizeof buf, "Key-chain sim | ERR: no accelerometer (resets every second)");
    else if (g_sim.asleep)
        snprintf(buf, sizeof buf, "Key-chain sim | SLEEP - shake/turn it or press B (button) | mode %s saved",
                 MODE_NAMES[s.mode]);
    else
        snprintf(buf, sizeof buf, "Key-chain sim | %s%s%s | idle %.0f s | shake %d/%d | roll %+.0f pitch %.0f | %s",
                 MODE_NAMES[s.mode], s.mode == KC_MODE_HEART ? " " : "",
                 s.mode == KC_MODE_HEART ? HEART_STATES[s.heart_state] : "", s.idle_ms / 1000.0,
                 s.shake_count, KC_SHAKE_JOLTS, g_sim.roll_deg, g_sim.pitch_deg, COLORS[color_idx].name);
    if (strcmp(buf, last)) { SDL_SetWindowTitle(win, buf); strcpy(last, buf); }
}

static void print_help(void)
{
    puts("Key-chain simulator - runs the portable firmware code (firmware/app) on a simulated board.\n"
         "  Mouse drag      turn the key-chain (roll); water, paddle and ball follow gravity\n"
         "  Left / Right    turn the key-chain        Up / Down   lay it flat / stand it up\n"
         "  Space           shake (next mode: WATER, LOVE, HEART, SAND, PONG, MAZE)\n"
         "  B               press the button (reset; wakes the device)\n"
         "  0               stand upright            C           LED colour\n"
         "  Esc             quit\n"
         "Idle 10 s (SAND, PONG, MAZE: 30 s) -> sleep (heart crumbles first). Moving the device or B wakes it.\n"
         "The current mode is saved in " FLASH_FILE " like the board's flash.");
}

int main(int argc, char **argv)
{
    double speed = 1.0;
    g_sim.accel_present = true;
    for (int i = 1; i < argc; i++) {
        if (!strcmp(argv[i], "--no-accel")) g_sim.accel_present = false;
        else if (!strcmp(argv[i], "--speed") && i + 1 < argc) speed = atof(argv[++i]);
        else { printf("usage: %s [--no-accel] [--speed X]\n", argv[0]); return 2; }
    }
    print_help();

    SDL_SetMainReady();
    if (SDL_Init(SDL_INIT_VIDEO) != 0) { fprintf(stderr, "SDL_Init: %s\n", SDL_GetError()); return 1; }
    SDL_SetHint(SDL_HINT_RENDER_SCALE_QUALITY, "1");
    SDL_Window *win = SDL_CreateWindow("Key-chain sim", SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED,
                                       WIN_W, WIN_H, SDL_WINDOW_ALLOW_HIGHDPI);
    SDL_Renderer *ren = win ? SDL_CreateRenderer(win, -1, SDL_RENDERER_ACCELERATED | SDL_RENDERER_PRESENTVSYNC) : NULL;
    if (!ren) { fprintf(stderr, "SDL: %s\n", SDL_GetError()); return 1; }
    SDL_SetRenderDrawBlendMode(ren, SDL_BLENDMODE_BLEND);
    SDL_RenderSetLogicalSize(ren, WIN_W, WIN_H);

    sim_init();                      /* power on with blank flash, then load the saved mode */
    flash_load();
    sim_reset_button();

    bool running = true, dragging = false;
    float drag_angle0 = 0, roll0 = 0;
    Uint64 t0 = SDL_GetPerformanceCounter(), freq = SDL_GetPerformanceFrequency();
    Uint64 last = t0;
    double sim_ms = g_sim.now_ms;

    while (running) {
        SDL_Event e;
        while (SDL_PollEvent(&e)) {
            if (e.type == SDL_QUIT) running = false;
            else if (e.type == SDL_KEYDOWN && !e.key.repeat) {
                switch (e.key.keysym.sym) {
                case SDLK_ESCAPE: running = false; break;
                case SDLK_SPACE: sim_shake(); break;
                case SDLK_b: sim_reset_button(); break;
                case SDLK_0: g_sim.roll_deg = 0; g_sim.pitch_deg = 0; break;
                case SDLK_c: color_idx = (color_idx + 1) % (int)(sizeof COLORS / sizeof COLORS[0]); break;
                default: break;
                }
            } else if (e.type == SDL_MOUSEBUTTONDOWN && e.button.button == SDL_BUTTON_LEFT) {
                dragging = true;
                drag_angle0 = atan2f(e.button.y - WIN_H / 2.0f, e.button.x - WIN_W / 2.0f);
                roll0 = g_sim.roll_deg;
            } else if (e.type == SDL_MOUSEBUTTONUP && e.button.button == SDL_BUTTON_LEFT) {
                dragging = false;
            } else if (e.type == SDL_MOUSEMOTION && dragging) {
                float a = atan2f(e.motion.y - WIN_H / 2.0f, e.motion.x - WIN_W / 2.0f);
                float d = (a - drag_angle0) * 57.29578f;
                while (d > 180) d -= 360;
                while (d < -180) d += 360;
                g_sim.roll_deg = roll0 + d;
                while (g_sim.roll_deg > 180) g_sim.roll_deg -= 360;
                while (g_sim.roll_deg < -180) g_sim.roll_deg += 360;
            }
        }

        Uint64 now = SDL_GetPerformanceCounter();
        double dt = (double)(now - last) / freq;
        last = now;
        if (dt > 0.1) dt = 0.1;                     /* window dragged / paused */
        const Uint8 *keys = SDL_GetKeyboardState(NULL);
        float rate = 120.0f * (float)dt;            /* degrees per second */
        if (keys[SDL_SCANCODE_LEFT]) g_sim.roll_deg -= rate;
        if (keys[SDL_SCANCODE_RIGHT]) g_sim.roll_deg += rate;
        if (keys[SDL_SCANCODE_UP]) g_sim.pitch_deg += rate;
        if (keys[SDL_SCANCODE_DOWN]) g_sim.pitch_deg -= rate;
        if (g_sim.pitch_deg > 90) g_sim.pitch_deg = 90;
        if (g_sim.pitch_deg < 0) g_sim.pitch_deg = 0;

        sim_ms += dt * 1000.0 * speed;
        sim_run_until((uint32_t)sim_ms);
        flash_save_if_changed();

        float shake_px = 0;
        if (g_sim.now_ms < g_sim.shake_until_ms)
            shake_px = ((g_sim.now_ms - g_sim.shake_start_ms) / 200 % 2) ? -14.0f : 14.0f;

        SDL_SetRenderDrawColor(ren, 34, 36, 44, 255);
        SDL_RenderClear(ren);
        draw_device(ren, shake_px);
        draw_hud(ren);
        SDL_RenderPresent(ren);
        update_title(win);
    }
    SDL_DestroyRenderer(ren);
    SDL_DestroyWindow(win);
    SDL_Quit();
    return 0;
}
