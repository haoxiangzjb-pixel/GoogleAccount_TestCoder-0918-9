#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate random filename
sub generate_random_filename {
    my $length = 8;
    my $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    my $random_name = '';
    
    for (1..$length) {
        $random_name .= substr($chars, rand(length($chars)), 1);
    }
    
    return $random_name . '.pl';
}

# Main script
sub main {
    # Check if log file is provided as argument
    if (@ARGV != 1) {
        print "Usage: $0 <log_file>\n";
        exit 1;
    }
    
    my $log_file = $ARGV[0];
    
    # Check if log file exists
    unless (-e $log_file) {
        print "Error: Log file '$log_file' does not exist.\n";
        exit 1;
    }
    
    # Open log file for reading
    open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";
    
    # Count errors
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for common error patterns (case insensitive)
        if ($line =~ /error|exception|fatal|critical|fail/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    # Generate random filename for output script
    my $output_script = generate_random_filename();
    
    # Create the output script that contains the error statistics
    open(my $out_fh, '>', $output_script) or die "Could not create output file '$output_script': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "use strict;\n";
    print $out_fh "use warnings;\n\n";
    
    print $out_fh "# Generated script containing error statistics from log file: $log_file\n";
    print $out_fh "# Total errors found: $error_count\n\n";
    
    print $out_fh "# Error lines found in the log:\n";
    for my $error_line (@error_lines) {
        print $out_fh "# $error_line\n";
    }
    
    print $out_fh "\nprint \"Log file: $log_file\\n\";\n";
    print $out_fh "print \"Total errors found: $error_count\\n\";\n";
    print $out_fh "\n# Additional processing can be done here\n";
    
    close($out_fh);
    
    print "Log parsing completed!\n";
    print "Found $error_count error(s) in '$log_file'\n";
    print "Generated output script: $output_script\n";
    
    # If user wants to see the generated script content
    if (@ARGV >= 2 && $ARGV[1] eq '--show') {
        print "\nGenerated script content:\n";
        print "-" x 40 . "\n";
        open(my $read_fh, '<', $output_script) or die "Could not read generated file: $!";
        while (my $line = <$read_fh>) {
            print $line;
        }
        close($read_fh);
    }
}

main();