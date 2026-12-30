#include "hexxd.h"

#include <ctype.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
  if (argc < 2) {
    fprintf(stderr, "Error: Missing filename...\n");
    return 1;
  }

  FILE *file = fopen(argv[1], "rb");
  if (file == NULL) {
    perror("fopen");
    return 1;
  }

  unsigned char buffer[16];
  size_t n;
  size_t offset = 0;

  while ((n = fread(buffer, 1, sizeof(buffer), file)) > 0) {
    printf("%08zx: ", offset);
    for (size_t i = 0; i < n; i++) {
      printf("%02x", buffer[i]);
      if (i % 2 == 1) {
        printf(" ");
      }
    }

    // Pad the ASCII characters to the left, regardless if it's less than 16

    if (n < 16) {
      for (size_t i = n; i < 16; i++) {
        printf("  ");
        if (i % 2 == 1) {
          printf(" ");
        }
      }
    }

    printf(" ");

    for (size_t i = 0; i < n; i++) {
      if (isprint(buffer[i])) {
        printf("%c", buffer[i]);
      } else {
        printf("%c", '.');
      }
    }
    
    offset += n;
    printf("\n");
  }

  fclose(file);
  return 0;
}