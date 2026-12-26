CC = clang
CFLAGS = -std=c11 -Wall -Wextra -Werror -O2
CPPFLAGS += -Iinclude -D_DEFAULT_SOURCE -MMD -MP

SRC = src/main.c \
      src/file_picker.c src/map.c src/motion.c src/algo.c src/render.c src/scan.c src/edit_map.c src/random_map.c
OBJ = $(SRC:.c=.o)
DEP = $(OBJ:.o=.d)
BIN = shortest_path

all: $(BIN)
$(BIN): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $(OBJ)

clean:
	rm -f $(OBJ) $(DEP) $(BIN)

.PHONY: all clean run rebuild
run: $(BIN)
	./$(BIN) $(ARGS)
rebuild: clean all

-include $(DEP)
