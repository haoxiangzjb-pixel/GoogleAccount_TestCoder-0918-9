#!/usr/bin/perl
use strict;
use warnings;

# Текст для поиска email-адресов
my $text = "Contact us at support\@example.com or sales\@company.org for more information. Also reachable at admin\@test-site.co.uk.";

# Регулярное выражение для поиска email-адресов (используем незахватывающие скобки для доменной части)
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)+/g;

# Вывод найденных email-адресов
print "Found emails: @emails\n";

# Сохраняем результаты в файл
open(my $fh, '>', 'found_emails.txt') or die "Could not open file 'found_emails.txt' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close($fh);

print "Emails saved to found_emails.txt\n";