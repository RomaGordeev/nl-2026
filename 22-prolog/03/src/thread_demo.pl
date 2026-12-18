:- module(thread_demo, [run_threads/0]).

worker(Name) :- format('Завершилась задача ~w~n', [Name]).

run_threads :-
    thread_create(worker(one), Id1, []),
    thread_create(worker(two), Id2, []),
    thread_join(Id1, true),
    thread_join(Id2, true).
