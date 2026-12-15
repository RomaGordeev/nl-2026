# Источники

## Общие сведения о языке D

- [Официальный сайт D](https://dlang.org/) — назначение и особенности языка.
- [История языка D](https://dlang.org/history.html) — создание и развитие языка.
- [Спецификация языка D](https://dlang.org/spec/spec.html) — актуальная спецификация языка D2.
- [История выпусков D](https://dlang.org/changelog/) — версии и изменения языка, компилятора и библиотеки.
- [Загрузка компиляторов](https://dlang.org/download.html) — актуальные версии DMD, LDC и GDC.
- [Programming in D — Ali Çehreli](https://dlang.org/book/) — учебник по языку D с примерами.

## Часть 1. Основы языка и практика

- [DMD](https://dlang.org/dmd.html) — компиляция и запуск программ.
- [RDMD](https://dlang.org/rdmd.html) — автоматическая сборка и запуск исходных файлов.
- [Run D](https://run.dlang.io/) — онлайн-среда для запуска примеров.
- [Types](https://dlang.org/spec/type.html) — основные типы данных.
- [Declarations](https://dlang.org/spec/declaration.html) — объявления переменных и вывод типов.
- [Type Qualifiers](https://dlang.org/spec/const3.html) — `const` и `immutable`.
- [Expressions](https://dlang.org/spec/expression.html) — операции, преобразования типов и `assert`.
- [Statements](https://dlang.org/spec/statement.html) — условия, циклы и области видимости.
- [Arrays](https://dlang.org/spec/arrays.html) — динамические массивы, индексация и добавление элементов.
- [Functions](https://dlang.org/spec/function.html) — функции, параметры и возвращаемые значения.
- [std.stdio](https://dlang.org/phobos/std_stdio.html) — консольный ввод и вывод.

## Часть 2. Структуры данных и организация кода

- [Associative Arrays](https://dlang.org/spec/hash-map.html) — ассоциативные массивы.
- [Structs and Unions](https://dlang.org/spec/struct.html) — структуры и их методы.
- [Classes](https://dlang.org/spec/class.html) — классы и наследование.
- [Interfaces](https://dlang.org/spec/interface.html) — интерфейсы.
- [Functions](https://dlang.org/spec/function.html) — делегаты и замыкания.
- [Templates](https://dlang.org/spec/template.html) — шаблоны функций и вывод параметров шаблонов.
- [std.range](https://dlang.org/phobos/std_range.html) — диапазоны.
- [std.algorithm.iteration](https://dlang.org/phobos/std_algorithm_iteration.html) — `filter` и `map`.
- [std.array](https://dlang.org/phobos/std_array.html) — преобразование диапазонов в массивы.
- [std.conv](https://dlang.org/phobos/std_conv.html) — преобразование данных с помощью `to`.
- [Statements](https://dlang.org/spec/statement.html) — `throw`, `try`, `catch`.
- [Unit Tests](https://dlang.org/spec/unittest.html) — встроенные тесты `unittest`.
- [std.file](https://dlang.org/phobos/std_file.html) — чтение и запись файлов (`readText`, `write`).
- [Modules](https://dlang.org/spec/module.html) — модули, пакеты, `package.d` и `public import`.
- [std.format](https://dlang.org/phobos/std_format.html) — форматирование текстовых отчётов.

## Часть 3. Память, параллелизм и возможности компилятора

- [DMD](https://github.com/dlang/dmd) — эталонный компилятор D.
- [LDC](https://github.com/ldc-developers/ldc) — компилятор на базе LLVM.
- [GDC](https://gcc.gnu.org/onlinedocs/gdc/) — компилятор D в составе GCC.
- [Automatic Memory Management](https://dlang.org/spec/garbage.html) — автоматическое управление памятью и сборщик мусора.
- [Arrays](https://dlang.org/spec/arrays.html) — срезы, `.dup`, `.idup` и статические массивы.
- [Functions](https://dlang.org/spec/function.html) — `ref`, `out`, `scope`, `@safe`, `@nogc`, `pure` и `nothrow`.
- [Memory Safety](https://dlang.org/spec/memory-safe-d.html) — безопасность работы с памятью.
- [Statements](https://dlang.org/spec/statement.html) — механизм `scope(exit)`.
- [Type Qualifiers](https://dlang.org/spec/const3.html) — неизменяемые и разделяемые данные.
- [std.concurrency](https://dlang.org/phobos/std_concurrency.html) — потоки и обмен сообщениями (`spawn`, `send`, `receiveOnly`).
- [std.parallelism](https://dlang.org/phobos/std_parallelism.html) — параллельные циклы, пул потоков и обработка исключений.
- [Conditional Compilation](https://dlang.org/spec/version.html) — условная компиляция и `static if`.
- [Template Mixins](https://dlang.org/spec/template-mixin.html) — генерация кода с помощью `mixin template`.

Основные источники — официальная спецификация D и документация стандартной библиотеки Phobos: https://dlang.org/phobos/.
