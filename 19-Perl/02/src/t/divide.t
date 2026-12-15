#!/usr/bin/env perl
use strict;
use warnings;

# Слайд 9: вместо ручных проверок — автоматический тест через Test::More.
# Запуск из каталога src:  perl t/divide.t    (или  prove t)

use FindBin;
use lib $FindBin::Bin . "/..";

use Test::More tests => 3;

# Тестируем именно модуль, поэтому подключаем его так же, как main.pl
use MathTools qw(square divide);

# Минимальный пример со слайда
is(divide(10, 2), 5, "division works");

is(square(4), 16, "square works");

# Проверка предусловия: деление на ноль должно умирать с нужным текстом
eval { divide(1, 0) };
like($@, qr/Division by zero/, "division by zero dies");
