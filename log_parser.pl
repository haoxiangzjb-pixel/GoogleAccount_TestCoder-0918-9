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
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if the log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

my $error_count = 0;
my @error_lines = ();

# Read each line and count errors
while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /ERROR/i) {
        $error_count++;
        push @error_lines, $line;
    }
}

close($fh);

# Print the results to console
print "Total errors found: $error_count\n";
print "Error details:\n";
foreach my $error_line (@error_lines) {
    print "  $error_line\n";
}

# Generate a random filename for the output
my $output_filename = generate_random_filename();

# Write the results to the randomly named Perl file
open(my $out_fh, '>', $output_filename) or die "Could not create file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated file with error statistics\n";
print $out_fh "# Log file: $log_file\n";
print $out_fh "# Total errors found: $error_count\n\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \@error_lines = (\n";
foreach my $error_line (@error_lines) {
    print $out_fh "    \"" . $error_line . "\",\n";
}
print $out_fh ");\n\n";
print $out_fh "# Print the results\n";
print $out_fh "print \"Total errors: \$error_count\\n\";\n";
print $out_fh "foreach my \$error (\@error_lines) {\n";
print $out_fh "    print \"\$error\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\nResults saved to: $output_filename\n";