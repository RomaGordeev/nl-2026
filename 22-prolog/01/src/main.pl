:- ensure_loaded('01_family.pl').
:- ensure_loaded('02_terms.pl').
:- ensure_loaded('03_recursion.pl').
:- ensure_loaded('04_control.pl').
:- ensure_loaded('05_conversions.pl').

main :-
    once(ancestor(anna, gleb)),
    writeln('ancestor(anna, gleb): true'),
    once(sibling(boris, vera)),
    writeln('sibling(boris, vera): true'),
    term_examples(A, N, S, L, P),
    format('Термы: ~q~n', [[A,N,S,L,P]]),
    unify_example(U),
    format('Унификация: ~w~n', [U]),
    arithmetic_example(R),
    format('Арифметика: ~w~n', [R]),
    once(factorial(5, F)),
    format('5! = ~w~n', [F]),
    my_sum([2,3,4], Sum),
    format('Сумма: ~w~n', [Sum]),
    adult_student(20, Status),
    format('Статус: ~w~n', [Status]),
    classify_age(17, Category),
    format('Категория: ~w~n', [Category]),
    all_descendants(anna, D),
    format('Потомки: ~w~n', [D]),
    findall(E, select_even([1,2,3,4], E), Evens),
    format('Чётные: ~w~n', [Evens]),
    conversion_examples(CA,CN,CS,CT),
    format('Преобразования: ~q~n', [[CA,CN,CS,CT]]),
    \+ parent(gleb, anna),
    writeln('parent(gleb, anna) не доказан.').
