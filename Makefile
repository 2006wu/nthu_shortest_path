CC = clang
CFLAGS = -std=c11 -Wall -Wextra -Werror -O2
CPPFLAGS += -Iinclude -D_DEFAULT_SOURCE -MMD -MP

SRC = src/main.c \
      src/file_picker.c src/map.c src/motion.c src/algo.c src/render.c src/scan.c src/edit_map.c src/random_map.c
OBJ = $(SRC:.c=.o)
DEP = $(OBJ:.o=.d)
BIN = shortest_path
TEST_BIN = tests/pathfinding
TEST_OBJ = tests/pathfinding.o src/algo.o src/motion.o src/render.o

all: $(BIN)
$(BIN): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $(OBJ)

clean:
	rm -f $(OBJ) $(DEP) $(BIN) $(TEST_BIN) tests/pathfinding.o tests/pathfinding.d

.PHONY: all clean run rebuild test
run: $(BIN)
	./$(BIN) $(ARGS)
rebuild: clean
	$(MAKE) all

$(TEST_BIN): $(TEST_OBJ)
	$(CC) $(CFLAGS) -o $@ $(TEST_OBJ)

test: $(TEST_BIN)
	./$(TEST_BIN)

-include $(DEP) tests/pathfinding.d
