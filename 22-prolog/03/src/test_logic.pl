:- begin_tests(logic_demo).
:- use_module('grammar_demo.pl').
:- use_module('constraints_demo.pl').
:- use_module('tree_demo.pl').

test(grammar) :- parse_command([move, left], move(left)).
test(constraint) :- solve_puzzle(1, 5).
test(path) :- path(a, d, [a,b,d]).

:- end_tests(logic_demo).
