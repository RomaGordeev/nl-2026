# Источники к презентациям по семейству ML

Материалы относятся к трём презентациям в каталогах `01`, `02` и `03`. База сравнения: Standard ML '97, OCaml 5.4 и F# 9. Номера слайдов указаны отдельно для каждой презентации. Для OCaml приведены ссылки именно на руководство версии 5.4; общие учебные страницы и документация инструментов могут обновляться.

Дата проверки ссылок: 30.11.2026.

## Общие спецификации и справочники

- Robin Milner, Mads Tofte, Robert Harper, David MacQueen. [The Definition of Standard ML, Revised](https://smlfamily.github.io/sml97-defn.pdf). MIT Press, 1997. Формальное определение Standard ML '97, синтаксис, типизация и модульная система.
- [The OCaml System, Release 5.4: Documentation and User's Manual](https://ocaml.org/manual/5.4/index.html), INRIA, 2025. [Полная версия в PDF](https://ocaml.org/manual/5.4/ocaml-5.4-refman.pdf) включает описание языка, инструментов и стандартной библиотеки.
- [The F# Language Specification](https://fsharp.org/specs/language-spec/). Спецификация и ссылки на RFC, дополняющие описание новых версий F#.
- Microsoft Learn: [F# Language Reference](https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/) и [What's New in F# 9](https://learn.microsoft.com/en-us/dotnet/fsharp/whats-new/fsharp-9). Источники для сравнений с F# и выбранной версии языка.

## Презентация 1: основы и базовые конструкции

Файл: [01/01.pdf](01/01.pdf). Исполняемые примеры и дополнительные команды: [01/src/README.md](01/src/README.md).

| Слайды | Тема | Источники |
| --- | --- | --- |
| 2 | История ML, Standard ML, OCaml и F# | [The History of Standard ML](https://smlfamily.github.io/history/index.html); [A History of OCaml](https://ocaml.org/history); [F# History](https://fsharp.org/history/) |
| 3-4 | Общие идеи семейства и версии языков | Спецификации из общего раздела; [OCaml 5.4: The Core Language](https://ocaml.org/manual/5.4/coreexamples.html) |
| 5-6, 12, 16 | Базовые и составные типы, варианты, кортежи и образцы | [Basic Data Types and Pattern Matching](https://ocaml.org/docs/basic-data-types) |
| 7-8 | Операторы и преобразования типов | [OCaml 5.4: Stdlib](https://ocaml.org/manual/5.4/api/Stdlib.html); [Expressions](https://ocaml.org/manual/5.4/expr.html) |
| 9, 11-12, 14 | Связывания, область видимости, функции, каррирование и замыкания | [Values and Functions](https://ocaml.org/docs/values-and-functions) |
| 10, 14, 17 | Общие изменяемые данные, ссылки и циклы | [Mutability and Imperative Control Flow](https://ocaml.org/docs/mutability-imperative-control-flow); [How to Work with the Garbage Collector](https://ocaml.org/docs/garbage-collection) |
| 13, 18 | Рекурсия, хвостовые вызовы и обход коллекций | [Loops and Recursions](https://ocaml.org/docs/loops-recursion); [OCaml 5.4: List](https://ocaml.org/manual/5.4/api/List.html) |
| 15-17, 19 | Условия, сопоставление с образцом, циклы и последовательность выражений | [OCaml 5.4: Expressions](https://ocaml.org/manual/5.4/expr.html); The Definition of Standard ML, Revised и F# Language Reference из общего раздела |
| 20 | Запуск примера, проверка версии и просмотр выведенных типов | [OCaml 5.4: Batch Compilation (ocamlc)](https://ocaml.org/manual/5.4/comp.html); [OCaml 5.4 Manual, глава 14: The Toplevel System or REPL (ocaml)](https://ocaml.org/manual/5.4/ocaml-5.4-refman.pdf) |

## Презентация 2: организация кода и работа с данными

Файл: [02/02.pdf](02/02.pdf). Описание примеров: [02/README.md](02/README.md).

| Слайды | Тема | Источники |
| --- | --- | --- |
| 3, 5 | Исключения, обработчики и `assert` | [OCaml 5.4: The Core Language](https://ocaml.org/manual/5.4/coreexamples.html); [Expressions](https://ocaml.org/manual/5.4/expr.html) |
| 4 | Ошибки как значения: `option` и `result` | [OCaml 5.4: Option](https://ocaml.org/manual/5.4/api/Option.html); [Result](https://ocaml.org/manual/5.4/api/Result.html) |
| 5 | Трассировки исключений и отладка байткода | [OCaml 5.4: Printexc](https://ocaml.org/manual/5.4/api/Printexc.html); [The Debugger (ocamldebug)](https://ocaml.org/manual/5.4/debugger.html) |
| 6-8 | Модули, сигнатуры, интерфейсы `.mli` и единицы компиляции | [OCaml 5.4: The Module System](https://ocaml.org/manual/5.4/moduleexamples.html); [Batch Compilation (ocamlc)](https://ocaml.org/manual/5.4/comp.html); спецификации SML и F# из общего раздела |
| 8 | Установка пакетов и описание сборки | [opam: Usage](https://opam.ocaml.org/doc/Usage.html); [Dune: executable](https://dune.readthedocs.io/en/stable/reference/dune/executable.html) |
| 9-11 | Параметрический полиморфизм и ограничение значений | [OCaml 5.4: The Core Language](https://ocaml.org/manual/5.4/coreexamples.html); [Polymorphism and Its Limitations](https://ocaml.org/manual/5.4/polymorphism.html) |
| 12-14 | Списки, массивы и сравнение со стандартной библиотекой SML | [OCaml 5.4: List](https://ocaml.org/manual/5.4/api/List.html); [Array](https://ocaml.org/manual/5.4/api/Array.html); [The Standard ML Basis Library](https://smlfamily.github.io/Basis/) |
| 15-16 | Множества, отображения, функторы и хеш-таблицы | [OCaml 5.4: Set](https://ocaml.org/manual/5.4/api/Set.html); [Map](https://ocaml.org/manual/5.4/api/Map.html); [Hashtbl](https://ocaml.org/manual/5.4/api/Hashtbl.html) |
| 17-18 | Консольный и файловый ввод-вывод | [OCaml 5.4: In_channel](https://ocaml.org/manual/5.4/api/In_channel.html); [Out_channel](https://ocaml.org/manual/5.4/api/Out_channel.html); [Printf](https://ocaml.org/manual/5.4/api/Printf.html) |
| 19 | Гарантированное закрытие ресурсов | [OCaml 5.4: Fun.protect](https://ocaml.org/manual/5.4/api/Fun.html); [In_channel](https://ocaml.org/manual/5.4/api/In_channel.html) |

Слайд 20 обобщает перечисленные темы и содержит сокращённый список источников.

## Презентация 3: парадигмы и среда выполнения

Файл: [03/03.pdf](03/03.pdf). Описание примеров: [03/README.md](03/README.md), команды запуска: [03/src/README.md](03/src/README.md).

| Слайды | Тема | Источники |
| --- | --- | --- |
| 3-6 | Конкурентность, параллелизм и общая память | [OCaml 5.4: Parallel Programming](https://ocaml.org/manual/5.4/parallelism.html); [Memory Model: The Hard Bits](https://ocaml.org/manual/5.4/memorymodel.html) |
| 4-5 | Домены и атомарные операции | [OCaml 5.4: Domain](https://ocaml.org/manual/5.4/api/Domain.html); [Atomic](https://ocaml.org/manual/5.4/api/Atomic.html) |
| 3, 6 | Асинхронность F# и обмен сообщениями в Concurrent ML | Microsoft Learn: [Async Expressions](https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/async-expressions), [Task Expressions](https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/task-expressions); [MLton: ConcurrentML, исходный текст официального руководства](https://raw.githubusercontent.com/MLton/mlton/master/doc/guide/src/ConcurrentML.adoc) |
| 7, 18 | Функциональный стиль, замыкания и совместное использование данных | [Values and Functions](https://ocaml.org/docs/values-and-functions); [Mutability and Imperative Control Flow](https://ocaml.org/docs/mutability-imperative-control-flow); [OCaml 5.4: List](https://ocaml.org/manual/5.4/api/List.html) |
| 8-9 | Объекты, классы, структурные типы, модули и интерфейсы | [OCaml 5.4 Manual, глава 3: Objects in OCaml](https://ocaml.org/manual/5.4/ocaml-5.4-refman.pdf); [The Module System](https://ocaml.org/manual/5.4/moduleexamples.html); Microsoft Learn: [Interfaces](https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/interfaces) |
| 10 | Образцы и дополнительные условия `when` | [OCaml 5.4: Patterns](https://ocaml.org/manual/5.4/patterns.html); [Expressions](https://ocaml.org/manual/5.4/expr.html) |
| 11-12 | Полиморфные варианты и GADT | [OCaml 5.4: Polymorphic Variants](https://ocaml.org/manual/5.4/polyvariant.html); [Generalized Algebraic Datatypes](https://ocaml.org/manual/5.4/gadts-tutorial.html) |
| 13 | Отложенные вычисления и `Lazy.force` | [OCaml 5.4: Expressions, раздел Lazy Expressions](https://ocaml.org/manual/5.4/expr.html); [OCaml 5.4 Manual, описание модуля Lazy](https://ocaml.org/manual/5.4/ocaml-5.4-refman.pdf) |
| 6, 14 | Обработчики эффектов и продолжения | [OCaml 5.4: Effect Handlers](https://ocaml.org/manual/5.4/effects.html); [Effect.Deep](https://ocaml.org/manual/5.4/api/Effect.Deep.html) |
| 15 | Байткод, машинный код и среда выполнения OCaml | [Batch Compilation (ocamlc)](https://ocaml.org/manual/5.4/comp.html); [The Runtime System (ocamlrun)](https://ocaml.org/manual/5.4/runtime.html); [Native-code Compilation (ocamlopt)](https://ocaml.org/manual/5.4/native.html) |
| 16 | Реализации Standard ML, MLton и выполнение .NET | The Definition of Standard ML, Revised из общего раздела; [MLton: официальный README](https://github.com/MLton/mlton/blob/master/README.adoc); Microsoft Learn: [Common Language Runtime (CLR) Overview](https://learn.microsoft.com/en-us/dotnet/standard/clr) |
| 17-18 | Сборка мусора и достижимость объектов | [OCaml 5.4: Parallel Programming](https://ocaml.org/manual/5.4/parallelism.html); [Gc](https://ocaml.org/manual/5.4/api/Gc.html); [Values and Functions](https://ocaml.org/docs/values-and-functions) |
| 19 | Время жизни файловых ресурсов и очистка | [OCaml 5.4: In_channel](https://ocaml.org/manual/5.4/api/In_channel.html); [Out_channel](https://ocaml.org/manual/5.4/api/Out_channel.html); [Fun.protect](https://ocaml.org/manual/5.4/api/Fun.html); Microsoft Learn: [Resource Management: The use Keyword](https://learn.microsoft.com/en-us/dotnet/fsharp/language-reference/resource-management-the-use-keyword) |

Слайд 20 обобщает перечисленные темы и содержит сокращённый список источников.
