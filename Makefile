# 简单的Makefile示例
CC = gcc
CFLAGS = -Wall -g
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# 默认目标
all: $(TARGET)

# 编译目标
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# 编译源文件
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# 清理目标
clean:
	rm -f $(OBJECTS) $(TARGET)

# 重新编译
rebuild: clean all

# 显示帮助信息
help:
	@echo "可用的目标:"
	@echo "  all      - 编译程序 (默认)"
	@echo "  clean    - 清理编译生成的文件"
	@echo "  rebuild  - 重新编译程序"
	@echo "  help     - 显示此帮助信息"

.PHONY: all clean rebuild help