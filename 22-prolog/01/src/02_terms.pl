% Примеры термов SWI-Prolog.
term_examples(Atom, Number, String, List, Struct) :-
    Atom = hello,
    Number = 42,
    String = "Привет",
    List = [one, two, three],
    Struct = point(2, 3).

% = унифицирует; == проверяет тождественность термов.
unify_example(X) :- X = point(2, 3).

arithmetic_example(Result) :-
    A = 7,
    B = 3,
    Result is A + B * 2.
