CC := clang
CFLAGS :=
LFLAGS :=

.PHONY: one two
all: build/dayone build/daytwo

build/dayone: build/obj/dayone.o build/obj/utils/utils.o
	mkdir -p build
	$(CC) $(LFLAGS) $^ -o $@

build/obj/dayone.o: dayone.c
	mkdir -p build/obj
	$(CC) $(CFLAGS) dayone.c -c -o build/obj/dayone.o

build/daytwo: build/obj/daytwo.o build/obj/utils/utils.o
	mkdir -p build
	$(CC) $(LFLAGS) $^ -o $@

build/obj/daytwo.o: daytwo.c
	mkdir -p build/obj
	$(CC) $(CFLAGS) daytwo.c -c -o build/obj/daytwo.o

# build/daythree: build/obj/daythree.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@
 
# build/obj/daythree.o: daythree.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) daythree.c -c -o build/obj/daythree.o
 
# build/dayfour: build/obj/dayfour.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@
 
# build/obj/dayfour.o: dayfour.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) dayfour.c -c -o build/obj/dayfour.o

# build/dayfive: build/obj/dayfive.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@
 
# build/obj/dayfive.o: dayfive.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) dayfive.c -c -o build/obj/dayfive.o

# build/daysix: build/obj/daysix.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@
 
# build/obj/daysix.o: daysix.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) daysix.c -c -o build/obj/daysix.o
 
# build/dayseven: build/obj/dayseven.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@
 
# build/obj/dayseven.o: dayseven.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) dayseven.c -c -o build/obj/dayseven.o

# build/dayeight: build/obj/dayeight.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@

# build/obj/dayeight.o: dayeight.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) dayeight.c -c -o build/obj/dayeight.o

# build/daynine: build/obj/daynine.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@

# build/obj/daynine.o: daynine.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) daynine.c -c -o build/obj/daynine.o

# build/dayten: build/obj/dayten.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@

# build/obj/dayten.o: dayten.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) dayten.c -c -o build/obj/dayten.o

# build/dayeleven: build/obj/dayeleven.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@

# build/obj/dayeleven.o: dayeleven.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) dayeleven.c -c -o build/obj/dayeleven.o

# build/daytwelve: build/obj/daytwelve.o build/obj/utils/utils.o
# 	mkdir -p build
# 	$(CC) $(LFLAGS) $^ -o $@

# build/obj/daytwelve.o: daytwelve.c
# 	mkdir -p build/obj
# 	$(CC) $(CFLAGS) daytwelve.c -c -o build/obj/daytwelve.o

build/obj/utils/utils.o: utils/utils.c
	mkdir -p build/obj/utils
	$(CC) $(CFLAGS) -c $< -o $@

.PHONY: clean
clean:
	rm -rf build/*
