#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more info. You can also reach admin\@test.net";

# Regular expression to find email addresses
my @emails = $text =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g;

# Print found emails
if (@emails) {
    print "Found emails:\n";
    foreach my $email (@emails) {
        print "$email\n";
    }
} else {
    print "No emails found.\n";
}