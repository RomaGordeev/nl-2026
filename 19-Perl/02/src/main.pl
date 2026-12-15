#!/usr/bin/env perl
use strict;
use warnings;

# Модуль MathTools.pm лежит в том же каталоге, что и скрипт.
# С Perl 5.26 текущий каталог не входит в @INC автоматически, поэтому путь
# добавляем явно: так `perl main.pl` работает из любого каталога.
use FindBin;
use lib $FindBin::Bin;

# Слайд 12: импорт только перечисленных имён из @EXPORT_OK
use MathTools qw(square divide);

# ==============================================================================
# 01. Flow Control: Conditions (Слайд 1, 2, 3)
# ==============================================================================

# Пример из титульного слайда (Слайд 1)
sub check_validity {
    my ($valid) = @_;
    if ($valid) {
        # process_data();
        print "Data processed successfully\n";
    } else {
        die "Invalid input";
    }
}

# Условия if / elsif / else (Слайд 2)
my $score = 85;
if ($score >= 90) {
    print "Excellent\n";
} elsif ($score >= 60) {
    print "Passed\n";
} else {
    print "Failed\n";
}

# Модификаторы условий, unless и тернарный оператор (Слайд 3)
my $age = 20;
print "Adult\n" if $age >= 18;

my $value = 10;
die "Invalid value\n" unless $value > 0;

my $status = "ok";
my $message = $status eq "ok" ? "Success" : "Error";


# ==============================================================================
# 02. Flow Control: Loops & Iterators (Слайды 4, 5)
# ==============================================================================

# Цикл while (Слайд 4)
my $i = 1;
while ($i <= 3) {
    print "$i\n";
    $i++;
}

# Цикл for по диапазону (Слайд 4)
for my $n (1..3) {
    print "$n\n";
}

# Итератор foreach с оператором next (Слайд 5)
my @numbers = (1, 2, 3, 4, 5);
foreach my $n (@numbers) {
    next if $n % 2 == 0;
    print "$n\n";
}


# ==============================================================================
# 03. Flow Control: Blocks & Scoping (Слайд 6)
# ==============================================================================

my $x = 10;
{
    my $x = 20;
    print "$x\n"; # 20
}
print "$x\n";     # 10


# ==============================================================================
# 04. Error Handling: Exceptions, Eval & Preconditions (Слайды 7, 8, 9)
# ==============================================================================

# Использование die и warn при работе с файлами (Слайд 7)
# (Закомментировано, чтобы не вызывать ошибку отсутствия файла при запуске)
=pod

my $file = "data.txt";
open my $fh, "<", $file or die "Cannot open $file: $!";
warn "File is empty\n" if -z $file;
close $fh;

=cut

# Перехват ошибок через eval (Слайд 8)
my $result = eval {
    die "Calculation failed\n";
    42;
};

if ($@) {
    warn "Error: $@";
} else {
    print "$result\n";
}

# Проверка предусловий в функции (Слайд 9): сама проверка живёт в MathTools::divide
print divide(10, 2), "\n";    # 5

# Автоматический тест вместо ручной проверки (Слайд 9): см. t/divide.t
# Запуск: perl t/divide.t   (или prove t)


# ==============================================================================
# 05. Packages, Modules & Exporter (Слайды 10, 11, 12)
# ==============================================================================

# Модуль MathTools.pm (слайды 10-12):
#   package MathTools;                 — своё пространство имён;
#   use Exporter 'import';             — механизм экспорта;
#   our @EXPORT_OK = qw(square divide);— импорт только по запросу;
#   завершающая 1;                     — признак успешной загрузки.
#
# Здесь модуль уже подключён в начале файла: use MathTools qw(square divide);

# Прямой вызов через полное имя работает и без импорта (Слайды 10, 11)
print MathTools::square(4), "\n";    # 16

# Вызов импортированного имени (Слайд 12)
print square(4), "\n";               # 16


# ==============================================================================
# 06. Integration Example (Слайд 13)
# ==============================================================================

# Фрагмент, объединяющий условия, ошибки и модули (Слайд 13)
sub integration_demo {
    # Как на слайде: без аргумента подставляется пустая строка, и проверка ниже
    # отбрасывает её как не-число — это и есть демонстрация ветки ошибки.
    my $input = $ARGV[0] // "";

    my $res = eval {
        die "Not a number\n" unless $input =~ /^-?\d+$/;
        square($input);
    };

    if ($@) {
        warn "Error: $@";
    } else {
        print "Result: $res\n";
    }
}

# Без аргумента:            perl main.pl     → Error: Not a number
# С числом:                 perl main.pl 7   → Result: 49
integration_demo();
