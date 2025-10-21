#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided as an argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if the file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!";

my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and extract words (sequences of letters and numbers)
    while ($line =~ /(\w+)/g) {
        my $word = lc($1);  # Convert to lowercase for case-insensitive counting
        $word_count{$word}++;
    }
}

close($fh);

# Sort words by frequency (in descending order)
my @sorted_words = sort { $word_count{$b} <=> $word_count{$a} } keys %word_count;

print "Word frequency count for file: $filename\n";
print "=" x 40 . "\n";
printf "%-20s %s\n", "Word", "Frequency";
print "-" x 40 . "\n";

foreach my $word (@sorted_words) {
    printf "%-20s %d\n", $word, $word_count{$word};
}