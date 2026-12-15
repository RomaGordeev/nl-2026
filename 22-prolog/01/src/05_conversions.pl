% Преобразования SWI-Prolog: атом, число, строка.
conversion_examples(Atom, Number, String, Term) :-
    atom_number(Atom, 123),
    atom_number('123', Number),
    number_string(Number, String),
    term_string(Term, "point(2,3)").
