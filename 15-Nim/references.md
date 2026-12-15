# Материалы к трём презентациям по Nim

## 01. Основы языка

- История языка и версия компилятора в примерах. [Nimrod 0.8.6](https://nim-lang.org/blog/2009/12/21/version-086-released.html), [переименование в Nim в версии 0.10.2](https://nim-lang.org/blog/2014/12/29/version-0102-released.html), [выпуск Nim 2.2.12](https://nim-lang.org/blog/2026/09/08/nim-2212.html).
- Среда запуска. [Установка Nim](https://nim-lang.org/install.html), [онлайн-компилятор Nim Playground](https://play.nim-lang.org/).
- Типы, преобразования, процедуры, области видимости и управление потоком. [Nim Manual](https://nim-lang.org/docs/manual.html), [Nim Tutorial I](https://nim-lang.org/docs/tut1.html).
- Замыкания и передача процедур. [Nim Tutorial II](https://nim-lang.org/docs/tut2.html).
- Владение строкой, параметры `sink` и явный `move`. [Nim Destructors and Move Semantics](https://nim-lang.org/docs/destructors.html).
- Преобразование строк в числа и повторение строк. [std/strutils](https://nim-lang.org/docs/strutils.html).

## 02. Ошибки, модули, ввод-вывод и коллекции

- Обработка исключений, видимость имён и обобщённые типы. [Nim Manual](https://nim-lang.org/docs/manual.html), [Nim Tutorial II](https://nim-lang.org/docs/tut2.html).
- Утверждения и параметры сборки. [std/assertions](https://nim-lang.org/docs/assertions.html), [Nim Compiler User Guide](https://nim-lang.org/docs/nimc.html).
- Консоль, потоки и файловые операции. [std/syncio](https://nim-lang.org/docs/syncio.html), [std/os](https://nim-lang.org/docs/os.html).
- Описание пакета и команды Nimble. [Создание пакетов](https://nim-lang.github.io/nimble/create-packages.html), [использование пакетов](https://nim-lang.github.io/nimble/use-packages.html).
- Преобразования последовательностей, таблицы, множества и двусторонние очереди. [std/sequtils](https://nim-lang.org/docs/sequtils.html), [std/tables](https://nim-lang.org/docs/tables.html), [std/sets](https://nim-lang.org/docs/sets.html), [std/deques](https://nim-lang.org/docs/deques.html).

## 03. Память, парадигмы, конкурентность и параллелизм

- ARC, ORC и уничтожение объектов. [Nim Memory Management](https://nim-lang.org/docs/mm.html), [Nim Destructors and Move Semantics](https://nim-lang.org/docs/destructors.html).
- Вычисления во время компиляции и виртуальная машина. [Nim Manual](https://nim-lang.org/docs/manual.html), [NimScript](https://nim-lang.org/docs/nims.html).
- Наследование, методы и требования к типам. [Nim Tutorial II](https://nim-lang.org/docs/tut2.html), [Nim Manual, экспериментальные возможности](https://nim-lang.org/docs/manual_experimental.html).
- Функциональные операции, лямбда-выражения и работа с деревом синтаксиса. [std/sequtils](https://nim-lang.org/docs/sequtils.html), [std/sugar](https://nim-lang.org/docs/sugar.html), [std/macros](https://nim-lang.org/docs/macros.html).
- Асинхронные процедуры и цикл событий. [std/asyncdispatch](https://nim-lang.org/docs/asyncdispatch.html).
- Пул потоков, ожидание результатов и синхронизация. [std/threadpool](https://nim-lang.org/docs/threadpool.html), [std/locks](https://nim-lang.org/docs/locks.html).
