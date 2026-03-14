#include "utils/utils.h"
#include <assert.h>
#include <stdio.h>

int part_one(char *file_name) {
  FILE *file = fopen(file_name, "r");
  if (!file) {
    print_error("Unable to open file provided");
    return 1;
  }

  return 0;
}

int part_two(char *file_name) {
  FILE *file = fopen(file_name, "r");
  if (!file) {
    print_error("Unable to open file provided");
    return 1;
  }

  return 0;
}
int main(int argc, char **argv) {
  printf("Passed in %d args\n", argc);

  if (argc < 2) {
    print_error("Not enough arguments");
    return 1;
  }

  char *file_name = argv[1];

  for (size_t i = 0; i < argc; ++i) {
    printf("\t argv[%zu] - %s\n", i, argv[i]);
  }

  assert(part_one(file_name) == 0);
  assert(part_two(file_name) == 0);

  return 0;
}
