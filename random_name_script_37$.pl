#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at admin\@example.com or support\@domain.org for assistance. You can also reach out to john.doe+newsletter\@mail.service.co.uk or invalid-email \@not-an-email.com";

# Regular expression to find email addresses
# This regex looks for:
# - One or more word characters, dots, or hyphens
# - Followed by an @ symbol
# - Followed by one or more word characters, dots, or hyphens
# - Followed by a dot and one or more word characters
my @emails = $text =~ /[\w\.\-]+@[\w\.\-]+\.\w+/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print " - $email\n";
}
