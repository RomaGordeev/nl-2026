#!/usr/bin/env perl
use strict;
use warnings;

# Слайд 10: конкурентность и параллелизм — fork и waitpid.
# Запуск: perl 10_fork.pl
#
# Расширенная версия примера со слайда: в выводе участвуют pid, добавлена
# проверка платформы. На слайде показан упрощённый вариант без этих деталей.
#
# fork() есть не на всех платформах (на Windows системного вызова нет),
# поэтому пример рассчитан на Linux/macOS или контейнер с Perl.

if ($^O eq "MSWin32") {
    die "fork() не поддерживается на Windows: запустите пример в Linux/macOS или Docker\n";
}

my $pid = fork();
die "fork failed: $!" unless defined $pid;

if ($pid == 0) {
    # Дочерний процесс: $pid равен 0
    print "Child process (pid=$$)\n";
    exit 0;
}

# Родительский процесс: $pid — идентификатор потомка
waitpid($pid, 0);

print "Parent process (pid=$$), child $pid finished\n";
