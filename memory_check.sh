#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：系统管理员
# 日期：$(date)

echo "系统内存使用情况报告"
echo "====================="
echo "生成时间: $(date)"
echo ""

# 显示内存使用情况
echo "内存使用详情:"
free -h

echo ""
echo "内存使用百分比:"
# 获取内存使用百分比
MEM_USAGE=$(free | grep Mem | awk '{printf "%.2f", $3/$2 * 100.0}')
echo "总内存使用率: $MEM_USAGE%"

echo ""
echo "详细内存信息 (/proc/meminfo):"
echo "前10行内存信息:"
head -10 /proc/meminfo

echo ""
echo "内存使用最高的前5个进程:"
ps aux --sort=-%mem | head -6

echo ""
echo "检查完成！"