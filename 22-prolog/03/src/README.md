# Презентация 03 — Prolog

Команды выполняются из `22-prolog/03/src`. Требуется SWI-Prolog. Используются только штатные библиотеки.

```bash
swipl -q -s main.pl -g main -t halt
swipl -q -s test_logic.pl -g run_tests -t halt
```

После загрузки `main.pl` в REPL:

```prolog
?- parse_command([move,left], C).
?- findall(X-Y,solve_puzzle(X,Y),Pairs).
?- path(a,d,Route).
?- run_threads.
?- queue_example(Value).
?- run_mutex(Count).
?- memory_demo.
?- statistics.
```

Сравнение арифметики и ограничений (после `use_module(library(clpfd))`):

```prolog
?- X is 2 + 3.
?- use_module(library(clpfd)).
?- X #= Y + 1, Y #= 4.
```
