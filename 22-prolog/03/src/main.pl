:- use_module('grammar_demo.pl').
:- use_module('constraints_demo.pl').
:- use_module('tree_demo.pl').
:- use_module('thread_demo.pl').
:- use_module('queue_demo.pl').
:- use_module('mutex_demo.pl').
:- use_module('memory_demo.pl').

main :-
    parse_command([move, left], Command),
    format('DCG: ~w~n', [Command]),
    findall(X-Y, solve_puzzle(X, Y), Pairs),
    format('CLP(FD): ~w~n', [Pairs]),
    path(a, d, Route),
    format('Путь: ~w~n', [Route]),
    run_threads,
    queue_example(Value),
    format('Сообщение: ~w~n', [Value]),
    run_mutex(Counter),
    format('Счётчик после двух потоков: ~w~n', [Counter]),
    memory_demo.
