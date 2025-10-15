#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing emails
my $text = "Contact us at support\@example.com or sales\@company.org for more information. Invalid: @.com or valid.better\@sub.domain.co.uk";

# Regular expression to find emails
# This regex is a simplified version and might not cover all edge cases
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Find all email matches
my @emails = $text =~ /($email_regex)/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}