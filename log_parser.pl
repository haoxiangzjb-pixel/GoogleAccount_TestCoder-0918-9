#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return "result_$random_string.pl";
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    my %error_counts = ();
    
    open(my $fh, '<', $log_file) or die "Could not open log file '$log_file': $!";
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns in the log line
        if ($line =~ /(?:ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)/i) {
            # Extract the specific error type
            if ($line =~ /(?:ERROR|Error|error|FATAL|Fatal|CRITICAL|Critical)[\s:]*([^\n\r]*)/i) {
                my $error_type = $1;
                $error_type =~ s/^\s+|\s+$//g;  # Trim whitespace
                $error_counts{$error_type}++;
            } else {
                # If we can't extract specific error, count the general error occurrence
                $error_counts{"General Error"}++;
            }
        }
    }
    
    close($fh);
    
    return %error_counts;
}

# Function to save results to a randomly named Perl file
sub save_results {
    my (%error_counts) = @_;
    my $output_file = generate_random_filename();
    
    open(my $fh, '>', $output_file) or die "Could not create output file '$output_file': $!";
    
    print $fh "#!/usr/bin/perl\n";
    print $fh "# Error statistics from log file\n";
    print $fh "# Generated on " . localtime() . "\n\n";
    print $fh "my \%error_statistics = (\n";
    
    for my $error_type (sort keys %error_counts) {
        print $fh "    '$error_type' => $error_counts{$error_type},\n";
    }
    
    print $fh ");\n\n";
    print $fh "# Print the results\n";
    print $fh "print \"Error Statistics:\\n\";\n";
    print $fh "for my \$error (sort keys \%error_statistics) {\n";
    print $fh "    print \"\$error: \$error_statistics{\$error}\\n\";\n";
    print $fh "}\n";
    
    close($fh);
    
    return $output_file;
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

if (!-e $log_file) {
    print "Error: Log file '$log_file' does not exist!\n";
    exit 1;
}

if (!-r $log_file) {
    print "Error: Cannot read log file '$log_file'!\n";
    exit 1;
}

print "Parsing log file: $log_file\n";

my %results = parse_log_file($log_file);

if (keys %results == 0) {
    print "No errors found in the log file.\n";
} else {
    my $output_file = save_results(%results);
    print "Error statistics have been saved to: $output_file\n";
    print "\nSummary:\n";
    for my $error_type (sort keys %results) {
        print "$error_type: $results{$error_type}\n";
    }
}