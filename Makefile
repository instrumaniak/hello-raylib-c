RAYLIB_PATH ?= ../raylib
RAYLIB_INCLUDE_PATH = ${RAYLIB_PATH}/src
RAYLIB_LIB_PATH = ${RAYLIB_PATH}/src

CC = gcc
CFLAGS = -Isrc -I${RAYLIB_INCLUDE_PATH} -Wall
LDFLAGS = -L${RAYLIB_LIB_PATH}
LIBS = -lraylib -lGL -lm -lpthread -ldl -lrt -lX11

build/game: src/game.c | build
	${CC} ${CFLAGS} -o $@ $< $(LDFLAGS) $(LIBS)

build:
	mkdir -p build

run: build/game
	./build/game

clean:
	rm -rf build

