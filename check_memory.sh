#!/bin/bash

# 检查系统内存使用情况脚本

echo "=== 系统内存使用情况 ==="
echo ""

# 使用 free 命令显示内存信息
echo "--- 内存概览 ---"
free -h

echo ""
echo "--- 详细内存信息 ---"
# 从 /proc/meminfo 读取详细信息
cat /proc/meminfo | head -20

echo ""
echo "--- 内存使用百分比 ---"
# 计算内存使用百分比
total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
available=$(grep MemAvailable /proc/meminfo | awk '{print $2}')
used=$((total - available))
percent=$(awk "BEGIN {printf \"%.2f\", ($used/$total)*100}")
echo "总内存: $((total/1024)) MB"
echo "已使用: $((used/1024)) MB"
echo "可用内存: $((available/1024)) MB"
echo "使用率: ${percent}%"

echo ""
echo "--- 按进程显示内存占用前10名 ---"
ps aux --sort=-%mem | head -11

echo ""
echo "检查时间: $(date)"
