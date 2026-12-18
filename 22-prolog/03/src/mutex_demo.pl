:- module(mutex_demo, [run_mutex/1]).
:- dynamic counter/1.

increment :-
    with_mutex(counter_lock,
        ( retract(counter(Old)),
          New is Old + 1,
          assertz(counter(New))
        )).

repeat_increment(0) :- !.
repeat_increment(N) :-
    N > 0,
    increment,
    N1 is N - 1,
    repeat_increment(N1).

run_mutex(Result) :-
    with_mutex(counter_lock,
        (retractall(counter(_)), assertz(counter(0)))),
    thread_create(repeat_increment(100), Id1, []),
    thread_create(repeat_increment(100), Id2, []),
    thread_join(Id1, true),
    thread_join(Id2, true),
    with_mutex(counter_lock,
        (counter(Result), retractall(counter(_)))).
