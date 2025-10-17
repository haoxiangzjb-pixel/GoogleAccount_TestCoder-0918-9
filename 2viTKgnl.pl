#!/usr/bin/perl
# 生成的错误统计脚本
# 原始日志文件: /workspace/sample.log
# 错误模式: ERROR|error|Error|failed|Failed
# 错误总数: 4

use strict;
use warnings;

# 错误统计结果
my $total_errors = 4;
my @error_messages = (
    "2023-10-01 10:05:22 ERROR Database connection failed",
    "2023-10-01 10:07:45 ERROR Failed to process request",
    "2023-10-01 10:09:33 ERROR Authentication error occurred",
    "2023-10-01 10:11:55 ERROR Connection timeout",
);

# 显示统计结果
print "日志文件: /workspace/sample.log\n";
print "错误总数: $total_errors\n";
print "详细错误信息:\n";
for my $i (0..$#error_messages) {
    print (($i+1) . ". $error_messages[$i]\n");
}

# 可以在这里添加更多的处理逻辑
