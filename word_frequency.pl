#!/usr/bin/perl
use strict;
use warnings;
use Data::Dumper;

# Check if filename is provided
if (@ARGV < 1) {
    die "Usage: $0 <filename>\n";
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    die "Error: File '$filename' not found.\n";
}

# Read the file
open(my $fh, '<', $filename) or die "Cannot open '$filename': $!\n";

my %word_freq;

while (my $line = <$fh>) {
    # Remove newline
    chomp $line;
    
    # Split into words (alphanumeric sequences)
    my @words = split(/\W+/, $line);
    
    foreach my $word (@words) {
        next unless length($word);  # Skip empty strings
        
        # Convert to lowercase for case-insensitive counting
        my $lower_word = lc($word);
        
        # Increment frequency count
        $word_freq{$lower_word}++;
    }
}

close($fh);

# Print results sorted by frequency (descending), then alphabetically
print "\nWord Frequency Analysis:\n";
print "=" x 40 . "\n";
printf "%-20s %s\n", "Word", "Frequency";
print "-" x 40 . "\n";

# Sort by frequency (descending), then by word (ascending)
foreach my $word (sort { 
    $word_freq{$b} <=> $word_freq{$a} || $a cmp $b 
} keys %word_freq) {
    printf "%-20s %d\n", $word, $word_freq{$word};
}

print "-" x 40 . "\n";
print "Total unique words: " . scalar(keys %word_freq) . "\n";
print "Total words: " . (scalar map { $word_freq{$_} } keys %word_freq) . "\n";
