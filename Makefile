CC = clang
CFLAGS = -std=c17 -Wall -Wextra -Werror -Wpedantic -Iinclude -g
TARGET = hexxd
SRCS = src/main.c src/dump.c
OBJS = $(SRCS:.c=.o)
$(TARGET): $(OBJS)
		$(CC) $(CFLAGS) $^ -o $@

src/main.o: src/main.c
	$(CC) -c $< -o $@

src/dump.o: src/dump.c
	$(CC) -c $< -o $@