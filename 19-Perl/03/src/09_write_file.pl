#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;

# Слайд 9: запись в файл в режиме добавления >>.
# Файл создаётся, если его ещё нет; старые строки не теряются.
# Запуск: perl 09_write_file.pl
#
# Расширенная версия примера со слайда: путь строится через FindBin, чтобы файл
# создавался рядом со скриптом. На слайде показан упрощённый вариант.

my $file = "$FindBin::Bin/log.txt";

open my $fh, ">>", $file
    or die "Cannot open $file: $!";

print {$fh} "Program started\n"
    or die "Cannot write $file: $!";

close $fh
    or die "Cannot close $file: $!";

print "В log.txt добавлена строка\n";
