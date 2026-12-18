# Презентация 02 — Prolog

Команды выполняются из `22-prolog/02/src`. Требуется SWI-Prolog. Используются только штатные библиотеки.

```sh
swipl -q -s main.pl -g main -t halt
swipl -q -s test_math.pl -g run_tests -t halt
```

`main.pl` автоматически демонстрирует модули, обработку списков, коллекции, динамическую базу, исключения и ввод-вывод. Файл `sample_io.txt` создаётся в текущей директории; его содержимое:

```text
Привет из Prolog!
Строка 2
```

Интерактивная демонстрация: `swipl -q -s main.pl`, затем запросы:

```prolog
?- math_utils:double(4, Y).
?- scale_all(3,[1,2,3],R).
?- positive_only([-2,0,3,5],R).
?- [Head|Tail] = [10,20,30].
?- append([a,b],[c],Result).
?- member(X,[red,green]).
?- sort([3,1,3,2,1], S).
?- list_to_set([3,1,3,2,1], S).
?- collection_examples(S, A, F).
?- P = person{name:"Анна",age:20}, get_dict(age,P,A).
?- store_demo(C).
?- safe_divide(10,2,R).
?- safe_divide(10,0,_).
?- error_demo.
?- writeln('Привет!').
?- format('Число: ~d~n', [42]).
?- read_line_to_string(user_input, Line).
?- run_io_demo('sample_io.txt', Content).
?- split_string("10,20,30", ",", "", Parts), maplist(number_string, Numbers, Parts).
```

Запрос с нулевым делителем намеренно вызывает исключение. Для тестов в REPL: `swipl -q -s test_math.pl`, затем `run_tests.`.

Docker (демонстрация без сохранения созданного файла на хосте):

```sh
docker build -t prolog-02 .
docker run --rm prolog-02
```
