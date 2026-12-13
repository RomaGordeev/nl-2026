# Презентация 01 — Prolog

Все команды выполняются из этой папки (`22-prolog/01/src`). Требуется SWI-Prolog; внешних пакетов нет.

## Запуск

```sh
swipl -q -s main.pl -g main -t halt
```

Интерактивно: `swipl`, затем:

```prolog
?- ['01_family.pl'].
?- ancestor(anna, gleb).
?- sibling(boris, vera).
?- ['main.pl'].
?- term_examples(A,N,S,L,P).
?- X = 2, X = 3.
?- X is 7 + 3 * 2.
?- 2 + 3 =:= 5.
?- 2 + 3 = 5.
?- 7 mod 3 =:= 1.
?- atom_number('123', N).
?- atom_number('не число', N).
?- factorial(5, F).
?- my_sum([2,3,4], S).
?- classify_age(17, Category).
?- findall(E, select_even([1,2,3,4],E), L).
?- select_even([1,2,3,4], E).
?- \+ parent(gleb, anna).
```

Для просмотра альтернатив нажимайте `;`. Для трассировки: `trace.`, затем `ancestor(anna, gleb).`, завершите через `notrace.`.

Docker:

```sh
docker build -t prolog-01 .
docker run --rm prolog-01
```

Онлайн: [SWISH](https://swish.swi-prolog.org/). Вставьте содержимое нужного файла (для `04_control.pl` также факты и правила из `01_family.pl`, без директивы `ensure_loaded`) и выполните запрос без `?-`.
