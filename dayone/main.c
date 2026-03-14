#include <assert.h>
#include <stdio.h>
#include <stdlib.h>

#include "../utils/utils.h"

int part_one(char *file_name) {
  FILE *file = fopen(file_name, "r");
  if (!file) {
    print_error("Unable to open file provided");
    return 1;
  }

  int code = 0;
  int dial = 50;

  char buffer[1024];

  while (fgets(buffer, sizeof(buffer), file)) {
    char m[30];
    char dir = buffer[0];

    size_t i = 1;
    while ((buffer[i] != '\0')) {
      m[(i - 1)] = buffer[i];
      ++i;
    }
    buffer[(i - 1)] = '\0';

    int magnitude = atoi(m);

    dial += (dir == 'L' ? (magnitude * -1) : magnitude);

    if ((dial % 100) == 0) {
      ++code;
    }
  }

  printf("Code: %d\n", code);

  return 0;
}

int part_two(char *file_name) {
  FILE *file = fopen(file_name, "r");
  if (!file) {
    print_error("Unable to open file provided");
    return 1;
  }

  int code = 0;
  int dial = 50;

  char buffer[1024];

  while (fgets(buffer, sizeof(buffer), file)) {
    char m[30];
    char dir = buffer[0];

    size_t i = 1;
    while ((buffer[i] != '\0')) {
      m[(i - 1)] = buffer[i];
      ++i;
    }
    buffer[(i - 1)] = '\0';

    int magnitude = atoi(m);

    while (magnitude > 0) {
      if (dir == 'L') {
        dial -= 1;
      } else {
        dial += 1;
      }

      if ((dial % 100) == 0) {
        ++code;
      }
      --magnitude;
    }
  }

  printf("Code: %d\n", code);
  return 0;
}

int main(int argc, char **argv) {
  if (argc < 2) {
    fprintf(stderr, "Not enough args\n");
  }

  char *file_name = argv[1];

  assert(part_one(file_name) == 0);
  assert(part_two(file_name) == 0);

  return 0;
}
