#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_filename {
    my $prefix = shift || "output";
    my @chars = ("a".."z", "A".."Z", "0".."9");
    my $random_string = "";
    $random_string .= $chars[rand @chars] for 1..8;
    return $prefix . "_" . $random_string . ".pl";
}

# 函数：解析日志文件并统计错误
sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在!\n";
        return;
    }
    
    # 统计错误的哈希表
    my %error_counts = ();
    my $total_errors = 0;
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    # 逐行读取并统计错误
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误关键词的行
        if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/i) {
            $total_errors++;
            
            # 提取错误类型
            if ($line =~ /(ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)[\s:]*([^\n\r]*)/i) {
                my $error_type = $1;
                my $error_desc = $2;
                
                # 清理错误描述
                $error_desc =~ s/^\s+|\s+$//g;
                
                # 统计错误类型
                $error_counts{$error_type}++;
            }
        }
    }
    
    close($fh);
    
    # 生成随机文件名
    my $output_file = generate_random_filename("error_stats");
    
    # 写入统计结果到随机命名的文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 错误统计结果\n";
    print $out_fh "# 从日志文件: $log_file\n\n";
    
    print $out_fh "# 总错误数: $total_errors\n";
    print $out_fh "my \$total_errors = $total_errors;\n\n";
    
    print $out_fh "# 各类型错误统计:\n";
    foreach my $error_type (sort keys %error_counts) {
        my $count = $error_counts{$error_type};
        print $out_fh "my \$${error_type}_count = $count;\n";
    }
    
    print $out_fh "\n# 错误类型哈希:\n";
    print $out_fh "my \%error_counts = (\n";
    foreach my $error_type (sort keys %error_counts) {
        my $count = $error_counts{$error_type};
        print $out_fh "    '$error_type' => $count,\n";
    }
    print $out_fh ");\n\n";
    
    print $out_fh "# 打印统计结果\n";
    print $out_fh "print \"日志文件 '$log_file' 统计结果:\\n\";\n";
    print $out_fh "print \"总错误数: \$total_errors\\n\";\n";
    print $out_fh "foreach my \$type (sort keys \%error_counts) {\n";
    print $out_fh "    print \"\$type: \$error_counts{\$type}\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "统计完成！结果已保存到: $output_file\n";
    print "总错误数: $total_errors\n";
    print "各类型错误统计:\n";
    foreach my $error_type (sort keys %error_counts) {
        my $count = $error_counts{$error_type};
        print "  $error_type: $count\n";
    }
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <log_file_path>\n";
    print "示例: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);