CC := clang
CFLAGS :=
LFLAGS :=

.PHONY: all
all: build/dayone

build/dayone: build/obj/dayone.o build/obj/utils/utils.o
	mkdir -p build
	$(CC) $(LFLAGS) $^ -o $@

build/obj/utils/utils.o: utils/utils.c
	mkdir -p build/obj/utils
	$(CC) $(CFLAGS) -c $< -o $@

build/obj/dayone.o: dayone/main.c
	mkdir -p build/obj
	$(CC) $(CFLAGS) dayone/main.c -c -o build/obj/dayone.o
