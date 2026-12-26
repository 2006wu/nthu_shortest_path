#include <assert.h>
#include <stdio.h>

#include "algo.h"
#include "motion.h"

static State corridor(void)
{
    State state = {0};
    state.rows = 1;
    state.cols = 4;
    state.car_h = 1;
    state.car_w = 1;
    state.car.direction = RIGHT;
    state.maze[0][0] = START;
    state.maze[0][1] = PATH;
    state.maze[0][2] = PATH;
    state.maze[0][3] = TARGET;
    state.targets[0] = (Target){.x = 0, .y = 3};
    state.target_cnt = 1;
    return state;
}

int main(void)
{
    State reachable = corridor();
    assert(dijkstra_one_target(&reachable, 0) == 0);
    assert(reachable.path_step == 4);
    for (int i = 0; i < reachable.path_step; i++) {
        assert(reachable.result_path[i][0] == 0);
        assert(reachable.result_path[i][1] == i);
        assert(reachable.result_path[i][2] == RIGHT);
    }

    State blocked = corridor();
    blocked.maze[0][2] = WALL;
    assert(dijkstra_one_target(&blocked, 0) < 0);
    assert(blocked.path_step == 0);
    assert(blocked.car.x == 0 && blocked.car.y == 0 && blocked.car.direction == RIGHT);

    State wide = corridor();
    wide.car_h = 2;
    wide.car_w = 2;
    assert(!forward_if_free(&wide));
    assert(wide.car.y == 0);
    puts("PASS: shortest corridor path, blocked target, and vehicle footprint");
}
