#!/usr/bin/perl
use strict;
use warnings;

# 日志分析统计结果
# 来源日志文件: sample.log

my $log_file = 'sample.log';
my $total_lines = 10;
my $error_count = 3;
my $warning_count = 2;
my $info_count = 3;
my $debug_count = 2;

print "日志文件: $log_file\n";
print "总行数: $total_lines\n";
print "错误次数: $error_count\n";
print "警告次数: $warning_count\n";
print "信息次数: $info_count\n";
print "调试次数: $debug_count\n";

# 执行统计显示
$total_lines; $error_count; $warning_count; $info_count; $debug_count;
