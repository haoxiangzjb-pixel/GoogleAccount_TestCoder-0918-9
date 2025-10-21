#!/usr/bin/perl
# Error statistics from log file
# Generated on Tue Oct 21 18:53:34 2025

my %error_statistics = (
    'Authentication failed' => 1,
    'Database connection failed' => 3,
    'File not found: /tmp/data.txt' => 1,
    'Server overload' => 1,
    'System crash detected' => 1,
);

# Print the results
print "Error Statistics:\n";
for my $error (sort keys %error_statistics) {
    print "$error: $error_statistics{$error}\n";
}
