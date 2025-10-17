# 编译目标
build:
	@echo "编译项目..."
	# 在这里添加实际的编译命令
	# 例如: gcc -o myprogram main.c

# 清理目标
clean:
	@echo "清理项目..."
	# 在这里添加实际的清理命令
	# 例如: rm -f myprogram *.o

# 默认目标
all: build

# 帮助信息
help:
	@echo "可用的目标:"
	@echo "  build - 编译项目"
	@echo "  clean - 清理项目"
	@echo "  all   - 编译项目 (默认)"
	@echo "  help  - 显示此帮助信息"