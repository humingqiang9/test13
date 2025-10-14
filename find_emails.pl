#!/usr/bin/perl
use strict;
use warnings;

# Текст для поиска
my $text = 'Please contact us at support@example.com or sales@company.org for more information. Invalid: @. Also valid: user.name+tag@domain.co.uk';

# Регулярное выражение для поиска email
my @emails = $text =~ /\b[\w][\w\.\+\-]*@[\w\-]+(?:\.[\w\-]+)+\b/g;

# Вывод найденных email
print "Found emails: " . join(", ", @emails) . "\n";

# Сохраняем результат в файл со случайным именем
my $random_filename = "email_results_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
print $fh "Found emails: " . join(", ", @emails) . "\n";
close($fh);

print "Results saved to: $random_filename\n";