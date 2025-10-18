#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return "log_stats_$random_string.pl";
}

# 主程序
sub main {
    # 检查命令行参数
    if (@ARGV < 1) {
        print "用法: $0 <日志文件路径> [输出文件路径]\n";
        print "如果未指定输出文件路径，则会生成一个随机命名的.pl文件\n";
        exit 1;
    }

    my $log_file = $ARGV[0];
    my $output_file = $ARGV[1] || generate_random_filename();

    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        exit 1;
    }

    # 统计错误次数
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my $debug_count = 0;
    my $total_lines = 0;

    while (my $line = <$fh>) {
        $total_lines++;
        
        # 转换为小写以进行不区分大小写的匹配
        my $lower_line = lc($line);
        
        if ($lower_line =~ /error/) {
            $error_count++;
        }
        if ($lower_line =~ /warning/) {
            $warning_count++;
        }
        if ($lower_line =~ /info/) {
            $info_count++;
        }
        if ($lower_line =~ /debug/) {
            $debug_count++;
        }
    }

    close($fh);

    # 创建输出文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

    # 写入统计结果到输出文件
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    print $out_fh "# 日志分析统计结果\n";
    print $out_fh "# 来源日志文件: $log_file\n\n";
    print $out_fh "my \$log_file = '$log_file';\n";
    print $out_fh "my \$total_lines = $total_lines;\n";
    print $out_fh "my \$error_count = $error_count;\n";
    print $out_fh "my \$warning_count = $warning_count;\n";
    print $out_fh "my \$info_count = $info_count;\n";
    print $out_fh "my \$debug_count = $debug_count;\n\n";
    print $out_fh "print \"日志文件: \$log_file\\n\";\n";
    print $out_fh "print \"总行数: \$total_lines\\n\";\n";
    print $out_fh "print \"错误次数: \$error_count\\n\";\n";
    print $out_fh "print \"警告次数: \$warning_count\\n\";\n";
    print $out_fh "print \"信息次数: \$info_count\\n\";\n";
    print $out_fh "print \"调试次数: \$debug_count\\n\";\n\n";
    print $out_fh "# 执行统计显示\n";
    print $out_fh "\$total_lines; \$error_count; \$warning_count; \$info_count; \$debug_count;\n";

    close($out_fh);

    print "日志分析完成！\n";
    print "源日志文件: $log_file\n";
    print "输出文件: $output_file\n";
    print "错误次数: $error_count\n";
    print "警告次数: $warning_count\n";
    print "信息次数: $info_count\n";
    print "调试次数: $debug_count\n";
    print "总行数: $total_lines\n";
}

# 执行主程序
main();