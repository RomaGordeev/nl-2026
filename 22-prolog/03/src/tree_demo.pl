:- module(tree_demo, [path/3]).

edge(a, b).
edge(a, c).
edge(b, d).
edge(c, e).

path(From, To, [From, To]) :- edge(From, To).
path(From, To, [From|Tail]) :-
    edge(From, Middle),
    path(Middle, To, Tail).
