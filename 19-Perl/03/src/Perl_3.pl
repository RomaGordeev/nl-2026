#!/usr/bin/env perl
use strict;
use warnings;
use feature 'say';
use Scalar::Util qw(weaken);

# Слайд 1: Титульный слайд (примеры переменных и хеша)
{
    my @numbers = (1, 2, 3, 4, 5);
    my %config = (
        language => "Perl",
        version  => 5,
    );
}

# Слайд 2: Обобщённые типы (передача ссылки на массив в подпрограмму)
{
    sub first_element {
        my ($items) = @_;
        return $items->[0];
    }

    my @numbers = (10, 20, 30);
    print first_element(\@numbers), "\n";
}

# Слайд 3: Как создавать повторно используемые структуры (анонимный массив)
{
    my $numbers = [10, 20, 30];

    sub get_item {
        my ($items, $index) = @_;
        return $items->[$index];
    }

    print get_item($numbers, 1), "\n";
}

# Слайд 4: Коллекции - Массив
{
    my @colors = ("red", "green", "blue");
    push @colors, "black";
    my $first = $colors[0];

    for my $color (@colors) {
        print "$color\n";
    }
}

# Слайд 5: Коллекции - Хеши
{
    my %user = (
        name => "Alex",
        age  => 21,
    );
    print $user{name}, "\n";
    $user{city} = "Berlin";
}

# Слайд 6: Коллекции - Множества (моделирование через хеш)
{
    my %seen;
    $seen{"apple"} = 1;
    $seen{"pear"}  = 1;
    $seen{"apple"} = 1;

    print "apple exists\n"
        if exists $seen{"apple"};
}

# Слайд 7: Ввод-вывод - Консоль (STDIN, chomp, say)
# (Закомментировано интерактивное чтение, чтобы скрипт не блокировался при запуске в ожидании ввода)
=pod

{
    use strict;
    use warnings;
    use feature 'say';

    print "Enter your name: ";
    my $name = <STDIN>;
    chomp $name;
    say "Hello, $name!";
}

=cut

# Слайд 8: Ввод-вывод - Файлы (чтение из файла)
# Запускаемый пример со слайда: 08_read_file.pl (читает data.txt рядом со скриптом)

# Слайд 9: Ввод-вывод - Запись в файл (режим добавления >>)
# Запускаемый пример со слайда: 09_write_file.pl (дописывает строку в log.txt)

# Слайд 10: Конкурентность и параллелизм (fork и waitpid)
# Запускаемый пример со слайда: 10_fork.pl (Linux/macOS или Docker, на Windows fork нет)

# Слайд 11: Парадигмы - ООП (пакеты, bless, методы)
{
    package Person;

    sub new {
        my ($class, $name) = @_;
        my $self = { name => $name };
        return bless $self, $class;
    }

    sub greet {
        my ($self) = @_;
        return "Hello, $self->{name}";
    }

    package main;

    my $person = Person->new("Alex");
    print $person->greet(), "\n";
}

# Слайд 12: Парадигмы - Функциональный подход (map и grep)
{
    my @numbers = (1, 2, 3, 4, 5);
    my @squares = map { $_ * $_ }
                  grep { $_ % 2 == 0 }
                  @numbers;
    print "@squares\n";
}

# Слайд 13: Парадигмы - Протоколы и контракты (проверка метода через can)
{
    sub process_item {
        my ($object) = @_;
        die "Missing process method"
            unless $object->can("process");
        return $object->process();
    }
}

# Слайд 14: Специфические конструкции (регулярные выражения s/// и $_)
{
    my @words = ("perl", "java", "python");
    for (@words) {
        s/^/lang: /;
    }
    print "$_\n" for @words;
}

# Слайд 15: Контекст (скалярный и списочный контекст)
{
    my @numbers = (10, 20, 30);
    my $count = @numbers;
    my @copy  = @numbers;

    print "$count\n";
    print "@copy\n";
}

# Слайд 17: Управление памятью (циклические и слабые ссылки)
{
    use Scalar::Util qw(weaken);

    my $parent = {};
    my $child  = {};

    $parent->{child} = $child;
    $child->{parent} = $parent;

    weaken($child->{parent});
}