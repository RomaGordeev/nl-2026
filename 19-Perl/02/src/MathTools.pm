package MathTools;

use strict;
use warnings;
use Exporter 'import';

# Слайд 12: экспорт по запросу, а не по умолчанию
our @EXPORT_OK = qw(square divide);

# Слайд 10-12: функция модуля — возведение в квадрат
sub square {
    my ($x) = @_;
    return $x * $x;
}

# Слайд 9: проверка предусловия живёт внутри функции
sub divide {
    my ($dividend, $divisor) = @_;

    die "Division by zero\n" if $divisor == 0;

    return $dividend / $divisor;
}

1;    # истинное значение: use/require считают модуль загруженным только тогда
