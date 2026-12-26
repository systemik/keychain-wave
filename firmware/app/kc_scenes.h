/* The SAND, PONG and MAZE scenes.
 * Each one draws a complete frame into fb (same layout as hal_display) and is stepped every
 * KC_SCENE_FRAME_MS. gx/gy is the gravity vector in display axes (~7.3 per g, gx > 0 = right,
 * gy < 0 = down when upright). No libc, integer or simple float maths only. */
#pragma once
#include <stdbool.h>
#include <stdint.h>
#include "kc_hal.h"

#define KC_SCENE_FRAME_MS 40

/* Mix something unpredictable (sensor noise, time) into the scenes' random generator. */
void kc_scenes_seed(uint32_t noise);

/* SAND: grains pour from the top and pile up; at mid level they drain through the bottom. */
void kc_sand_init(uint8_t fb[KC_PIXELS]);
void kc_sand_step(uint8_t fb[KC_PIXELS]);

/* PONG: tilt left/right moves the bottom paddle, the top one is the CPU. First to 5. */
void kc_pong_init(uint8_t fb[KC_PIXELS]);
void kc_pong_step(uint8_t fb[KC_PIXELS], float gx);

/* MAZE: the blinking ball rolls with gravity; get it out through the gap at the top right. */
void kc_maze_init(uint8_t fb[KC_PIXELS]);
void kc_maze_step(uint8_t fb[KC_PIXELS], float gx, float gy);

/* State for tests and debugging. */
typedef struct {
    bool     draining;                  /* SAND */
    uint8_t  you, cpu;                  /* PONG score */
    float    ball_x, ball_y, paddle_x;  /* PONG: ball, left end of the player's paddle */
    int8_t   maze_x, maze_y;            /* MAZE: ball */
    uint16_t mazes_solved;
    const uint16_t *maze_walls;         /* MAZE: KC_H rows, y = 0 first, bit x = wall */
} kc_scenes_status_t;
kc_scenes_status_t kc_scenes_status(void);
