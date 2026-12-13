:- use_module('math_utils.pl').
:- use_module('higher_order.pl').
:- use_module('collections.pl').
:- use_module('dynamic_store.pl').
:- use_module('errors.pl').
:- use_module('io_examples.pl').
:- use_module(library(readutil)).
:- use_module(library(apply)).
:- use_module(library(debug)).

main :-
    safe_divide(10, 2, Result),
    format('Ответ: ~w~n', [Result]),
    double(4, D),
    format('Удвоение: ~w~n', [D]),
    assertion(D =:= 8),
    scale_all(3, [1,2,3], Scaled),
    format('maplist: ~w~n', [Scaled]),
    positive_only([-2,0,3,5], Positive),
    format('include: ~w~n', [Positive]),
    collection_examples(Sorted, Age, First),
    format('Множество: ~w; возраст: ~w; первый элемент: ~w~n', [Sorted, Age, First]),
    once(store_demo(Count)),
    format('Динамическая база: ~w~n', [Count]),
    error_demo,
    writeln('Привет!'),
    format('Число: ~d~n', [42]),
    run_io_demo('sample_io.txt', Content),
    format('Содержимое файла:~n~s', [Content]),
    split_string("10,20,30", ",", "", Parts),
    maplist(number_string, Numbers, Parts),
    format('Числа: ~w~n', [Numbers]).
