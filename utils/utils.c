#include "utils.h"
#include <stdio.h>

void print_debug(char *message) { printf("[DEBUG] %s", message); }
void print_error(char *message) { fprintf(stderr, "%s", message); }
