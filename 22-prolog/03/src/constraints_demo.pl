:- module(constraints_demo, [solve_puzzle/2]).
:- use_module(library(clpfd)).

solve_puzzle(X, Y) :-
    [X, Y] ins 1..5,
    X + Y #= 6,
    X #< Y,
    labeling([], [X, Y]).
