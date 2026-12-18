% Рекурсия: база и шаг.
factorial(0, 1).
factorial(N, Result) :-
    integer(N), N > 0,
    N1 is N - 1,
    factorial(N1, Prev),
    Result is N * Prev.

my_sum([], 0).
my_sum([Head|Tail], Sum) :-
    my_sum(Tail, Rest),
    Sum is Head + Rest.
