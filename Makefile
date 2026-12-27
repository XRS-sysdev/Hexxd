CC = clang
CFLAGS = -Wall -Wextra -Werror -std=c11 -Iinclude -g -fsanitize=address,undefined
LDFLAGS = -fsanitize=address,undefined

SRC_DIR = src
BUILD_DIR = build
TARGET = hexxd

SRCS = $(wildcard $(SRC_DIR)/*.c)
OBJS = $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SRCS))

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(LDFLAGS) -o $@ $^

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR) $(TARGET)

.PHONY: all clean test