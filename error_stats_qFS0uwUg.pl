#!/usr/bin/perl
# 错误统计结果
# 从日志文件: /workspace/test.log

# 总错误数: 7
my $total_errors = 7;

# 各类型错误统计:
my $CRITICAL_count = 1;
my $ERROR_count = 5;
my $FATAL_count = 1;

# 错误类型哈希:
my %error_counts = (
    'CRITICAL' => 1,
    'ERROR' => 5,
    'FATAL' => 1,
);

# 打印统计结果
print "日志文件 '/workspace/test.log' 统计结果:\n";
print "总错误数: $total_errors\n";
foreach my $type (sort keys %error_counts) {
    print "$type: $error_counts{$type}\n";
}
