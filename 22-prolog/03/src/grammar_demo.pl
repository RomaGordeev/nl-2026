:- module(grammar_demo, [parse_command/2]).

% DCG: правила описывают последовательность токенов.
command(move(Direction)) --> [move], direction(Direction).
direction(left)  --> [left].
direction(right) --> [right].

parse_command(Tokens, Command) :-
    phrase(command(Command), Tokens).
