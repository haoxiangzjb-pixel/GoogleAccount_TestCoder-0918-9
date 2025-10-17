#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [错误模式]\n";
    print "例如: $0 /var/log/system.log\n";
    print "      $0 /var/log/system.log ERROR\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $error_pattern = defined $ARGV[1] ? $ARGV[1] : "ERROR|error|Error|failed|Failed";

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 统计错误数量
my $error_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /$error_pattern/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# 显示结果
print "日志文件: $log_file\n";
print "使用的错误模式: $error_pattern\n";
print "错误总数: $error_count\n";

if (@error_lines) {
    print "\n错误详情:\n";
    for my $i (0..$#error_lines) {
        print (($i+1) . ". $error_lines[$i]\n");
    }
} else {
    print "\n未找到错误信息\n";
}

# 生成随机文件名并保存结果
my $output_file = generate_random_filename();

# 创建包含统计结果的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh <<EOF;
#!/usr/bin/perl
# 生成的错误统计脚本
# 原始日志文件: $log_file
# 错误模式: $error_pattern
# 错误总数: $error_count

use strict;
use warnings;

# 错误统计结果
my \$total_errors = $error_count;
my \@error_messages = (
EOF

for my $error_line (@error_lines) {
    # 转义引号和反斜杠
    $error_line =~ s/\\/\\\\/g;
    $error_line =~ s/"/\\"/g;
    print $out_fh "    \"$error_line\",\n";
}

print $out_fh <<EOF;
);

# 显示统计结果
print "日志文件: $log_file\\n";
print "错误总数: \$total_errors\\n";
print "详细错误信息:\\n";
for my \$i (0..\$#error_messages) {
    print ((\$i+1) . ". \$error_messages[\$i]\\n");
}

# 可以在这里添加更多的处理逻辑
EOF

close($out_fh);

print "\n结果已保存到随机命名的脚本文件: $output_file\n";
print "该脚本包含原始日志的错误统计信息\n";