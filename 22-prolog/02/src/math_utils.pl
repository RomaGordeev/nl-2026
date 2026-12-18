:- module(math_utils, [safe_divide/3, double/2]).
:- use_module(library(error)).

safe_divide(A, B, Result) :-
    must_be(number, A),
    must_be(number, B),
    ( B =:= 0
    -> throw(error(zero_division, safe_divide/3))
    ;  Result is A / B
    ).

double(X, Y) :- Y is X * 2.

% Внутренний предикат, не включённый в экспорт модуля.
internal_note :- writeln('Внутренний предикат math_utils').
