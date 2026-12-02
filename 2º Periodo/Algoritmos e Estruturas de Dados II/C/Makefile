CC = cc
CFLAGS = -Wall -Wextra -Iinclude -MMD -MP

SRC = main.c $(wildcard src/*.c)
OBJ = $(patsubst %.c,build/%.o,$(notdir $(SRC)))
DEP = $(OBJ:.o=.d)

TARGET = bin/main

all: $(TARGET)

$(TARGET): $(OBJ) | bin
	$(CC) $(OBJ) -o $@

build/main.o: main.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build/%.o: src/%.c | build
	$(CC) $(CFLAGS) -c $< -o $@

build:
	mkdir -p build

bin:
	mkdir -p bin

run: all
	./$(TARGET)

clean:
	rm -rf build bin

-include $(DEP)

.PHONY: all run clean
