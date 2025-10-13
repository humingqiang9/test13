#!/usr/bin/perl
use strict;
use warnings;

# Check for correct number of arguments
if (@ARGV != 1) {
    print "Usage: $0 <input_file.txt>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if the file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Hash to store word frequencies
my %word_count;

# Open and read the file
open(my $fh, '<', $filename) or die "Could not open '$filename' $!";

while (my $line = <$fh>) {
    chomp $line;
    # Convert to lowercase and split into words (handles punctuation)
    my @words = split(/\W+/, lc $line);
    foreach my $word (@words) {
        # Only count non-empty strings
        if ($word) {
            $word_count{$word}++;
        }
    }
}

close $fh;

# Print the word frequencies
print "Word Frequencies in '$filename':\n";
foreach my $word (sort keys %word_count) {
    print "$word: $word_count{$word}\n";
}