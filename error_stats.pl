#!/usr/bin/perl
use strict;
use warnings;
use Time::Piece;
use File::Spec;

# 检查命令行参数
if (@ARGV < 1) {
    die "用法: $0 <日志文件路径> [输出目录]\n";
}

my $log_file = $ARGV[0];
my $output_dir = @ARGV > 1 ? $ARGV[1] : '.';

# 检查日志文件是否存在
unless (-f $log_file) {
    die "错误: 日志文件 '$log_file' 不存在\n";
}

# 统计变量
my %error_counts;
my $total_errors = 0;

# 读取日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!\n";

while (my $line = <$fh>) {
    # 匹配常见的错误模式（可根据实际日志格式调整）
    if ($line =~ /\b(ERROR|ERRORS?|FATAL|FAILED|FAILURE|WARN(ING)?S?)\b/i) {
        chomp($line);
        
        # 提取错误类型
        my $error_type = 'UNKNOWN';
        if ($line =~ /\b(ERROR|ERRORS?)\b/i) {
            $error_type = 'ERROR';
        } elsif ($line =~ /\b(FATAL)\b/i) {
            $error_type = 'FATAL';
        } elsif ($line =~ /\b(WARN(ING)?S?)\b/i) {
            $error_type = 'WARNING';
        } elsif ($line =~ /\b(FAILED|FAILURE)\b/i) {
            $error_type = 'FAILED';
        }
        
        # 统计错误类型
        $error_counts{$error_type}++;
        $total_errors++;
    }
}

close($fh);

# 生成随机文件名
my $timestamp = localtime->strftime('%Y%m%d_%H%M%S');
my $random_suffix = int(rand(9000)) + 1000;  # 4位随机数
my $output_file = sprintf("%s/stats_%s_%d.pl", $output_dir, $timestamp, $random_suffix);

# 创建输出脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!\n";

print $out_fh <<'EOF';
#!/usr/bin/perl
use strict;
use warnings;

# 错误统计结果
my %error_counts = (
EOF

# 输出统计数据
foreach my $type (sort keys %error_counts) {
    printf $out_fh "    '%s' => %d,\n", $type, $error_counts{$type};
}

print $out_fh <<'EOF';
);

# 总错误数
my $total_errors = 0;
$total_errors += $_ for values %error_counts;

# 打印统计结果
print "=" x 50, "\n";
print "日志错误统计报告\n";
print "=" x 50, "\n";
print "总错误数: $total_errors\n\n";
print "错误类型分布:\n";
print "-" x 50, "\n";

foreach my $type (sort keys %error_counts) {
    my $percentage = $total_errors > 0 ? ($error_counts{$type} / $total_errors * 100) : 0;
    printf "  %-15s : %5d 次 (%.2f%%)\n", $type, $error_counts{$type}, $percentage;
}

print "=" x 50, "\n";

# 可选：按分钟统计错误（如果日志包含时间戳）
sub analyze_by_minute {
    print "\n按分钟分析错误分布:\n";
    print "-" x 50, "\n";
    # 这里可以根据实际日志格式添加时间分析逻辑
}

# 分析调用
# analyze_by_minute();
EOF

close($out_fh);

# 设置执行权限
chmod 0755, $output_file;

print "\n统计完成！\n";
print "输出文件: $output_file\n";
print "总错误数: $total_errors\n";
