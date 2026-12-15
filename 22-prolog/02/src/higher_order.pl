:- module(higher_order, [scale_all/3, positive_only/2]).
:- use_module(library(apply)).

scale_all(Factor, Input, Output) :-
    maplist(multiply_by(Factor), Input, Output).

multiply_by(Factor, X, Y) :- Y is Factor * X.

positive_only(Input, Positive) :-
    include(is_positive, Input, Positive).

is_positive(X) :- X > 0.
