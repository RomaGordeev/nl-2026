:- module(memory_demo, [memory_demo/0]).

memory_demo :-
    garbage_collect,
    writeln('Сборка мусора выполнена.'),
    writeln('Для подробной статистики в REPL вызовите statistics.').
