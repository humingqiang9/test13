#!/usr/bin/perl
use strict;
use warnings;

my $text = 'Please contact us at support@example.com or sales@company.org for more information. Invalid: @. Also valid: user.name+tag@domain.co.uk';
print "Text: $text\n";

# Регулярное выражение для поиска email
my @emails = $text =~ /\b[\w][\w\.\+\-]*@[\w\-]+(\.[\w\-]+)+\b/g;

print "Found emails: " . join(", ", @emails) . "\n";

# Проверим, что происходит с матчами, посмотрим на все подстроки, соответствующие шаблону
my $temp_text = $text;
while ($temp_text =~ m/(\b[\w][\w\.\+\-]*@[\w\-]+(\.[\w\-]+)+\b)/g) {
    print "Match: $1\n";
}