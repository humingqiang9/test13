#!/usr/bin/perl
use strict;
use warnings;

# Пример строки с электронной почтой
my $text = "Please contact us at support\@example.com or sales\@company.org for more information.";

# Регулярное выражение для поиска email
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Поиск и вывод найденных email
while ($text =~ /($email_regex)/g) {
    print "Найден email: $1\n";
}