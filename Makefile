CC = clang
CFLAGS = -std=c23 -Wall -Wextra -Werror -Wpedantic -Iinclude -g
TARGET = hexxd
SRCS = src/main.c src/dump.c
OBJS = $(SRCS:.c=.o)

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $^ -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@