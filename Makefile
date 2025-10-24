# 编译目标
compile:
	@echo "Compiling the project..."
	# 这里可以添加实际的编译命令，例如：
	# gcc -o myprogram main.c utils.c

# 清理目标
clean:
	@echo "Cleaning up..."
	# 这里可以添加实际的清理命令，例如：
	# rm -f myprogram *.o

# 默认目标
all: compile

# 伪目标声明
.PHONY: compile clean all