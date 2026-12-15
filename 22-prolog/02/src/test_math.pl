:- use_module(library(plunit)).
:- begin_tests(math_utils).
:- use_module('math_utils.pl').

test(divide) :- safe_divide(10, 2, R), R =:= 5.
test(double) :- double(4, 8).
test(zero, [throws(error(zero_division, _))]) :-
    safe_divide(10, 0, _).

:- end_tests(math_utils).
