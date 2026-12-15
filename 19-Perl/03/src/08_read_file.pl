#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;

# Слайд 8: чтение файла — open, <$fh>, close.
# Запуск: perl 08_read_file.pl
#
# Расширенная версия примера со слайда: путь строится через FindBin, добавлены
# счётчики строк. На слайде показан упрощённый вариант — логика та же.

# data.txt лежит рядом со скриптом, поэтому путь строим от каталога скрипта
my $file = "$FindBin::Bin/data.txt";

open my $fh, "<", $file
    or die "Cannot open $file: $!";

my $lines  = 0;
my $errors = 0;

while (my $line = <$fh>) {
    $lines++;
    chomp $line;              # убираем завершающий перевод строки

    print "$lines: $line\n";

    $errors++ if $line =~ /error/i;   # регулярное выражение из части 1
}

close $fh
    or die "Cannot close $file: $!";

print "---\n";
print "Прочитано строк: $lines\n";
print "Строк с ошибками: $errors\n";
