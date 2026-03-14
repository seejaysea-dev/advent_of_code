#include <stdio.h>
#include <stdlib.h>

#include "../utils/utils.h"

int main(int argc, char **argv) {
  if (argc < 2) {
    fprintf(stderr, "Not enough args\n");
  }

  char *file_name = argv[1];
  printf("Attempting to open %s\n", file_name);

  FILE *file = fopen(file_name, "r");
  if (!file) {
    print_error("Unable to open file provided");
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

    printf("Raw %s -> %c / %s", buffer, dir, m);

    int magnitude = atoi(m);
    magnitude = dir == 'L' ? (magnitude * -1) : magnitude;
    dial += magnitude;

    printf("magnitude: %d -> dial: %d\n", magnitude, dial);
    if ((dial % 100) == 0) {
      printf("click\n");
      ++code;
    }
  }

  printf("Code: %d\n", code);
  return 0;
}
