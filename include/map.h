#pragma once
#include "world.h"

#define MAP_TARGET_DIR "map/target"
#define MAP_SCAN_DIR "map/scan"

int load_map_and_init(State *S, const char *map_file); // 0=ok, <0=err
int load_random_map(State *S, int r, int c);
