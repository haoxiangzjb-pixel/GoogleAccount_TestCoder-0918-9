#!/usr/bin/perl
use strict;
use warnings;

# Function to count errors in a log file
sub count_errors {
    my ($log_file) = @_;
    
    # Check if the log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        return;
    }
    
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for lines containing 'ERROR' (case insensitive)
        if ($line =~ /ERROR/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    print "Total errors found: $error_count\n";
    
    if (@error_lines) {
        print "\nError details:\n";
        foreach my $error_line (@error_lines) {
            print "$error_line\n";
        }
    }
    
    return $error_count;
}

# Main execution
if (@ARGV < 1) {
    print "Usage: $0 <log_file_path>\n";
    print "Example: $0 /path/to/your/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
print "Analyzing log file: $log_file\n";
print "=" x 50 . "\n";

my $error_count = count_errors($log_file);

print "=" x 50 . "\n";
print "Analysis complete.\n";