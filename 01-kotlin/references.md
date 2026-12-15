# Источники материалов (Kotlin)

## Часть 1. Общие сведения, типы данных и функции
- [Kotlin Release Process](https://kotlinlang.org/docs/releases.html) — схема релизов (Language, Tooling, Bug fix) и история версий
- [Working with the Command-Line Compiler](https://kotlinlang.org/docs/command-line.html) — компиляция и запуск программ через `kotlinc` и JVM
- [Basic Syntax](https://kotlinlang.org/docs/basic-syntax.html) — синтаксис, точка входа `main()`, переменные `val`/`var`
- [Basic Types](https://kotlinlang.org/docs/basic-types.html) — числовые типы, явные преобразования, строки и массивы
- [Null Safety](https://kotlinlang.org/docs/null-safety.html) — nullable-типы, `?.`, `?:`, `!!`
- [Type Checks and Casts](https://kotlinlang.org/docs/typecasts.html) — `is`, smart casts, `as` / `as?`
- [Functions](https://kotlinlang.org/docs/functions.html) и [Higher-Order Functions and Lambdas](https://kotlinlang.org/docs/lambdas.html) — параметры, рекурсия (`tailrec`), замыкания
- [Kotlin Language Specification](https://kotlinlang.org/spec/introduction.html) — спецификация языка и области видимости

## Часть 2. Поток управления, ошибки, дженерики, коллекции и I/O
- [Conditions and Loops](https://kotlinlang.org/docs/control-flow.html) — `if`, `when`, `for`, `while`, метки
- [Iterators](https://kotlinlang.org/docs/iterators.html) и [Sequences](https://kotlinlang.org/docs/sequences.html) — интерфейс `Iterator`, `NoSuchElementException`, ленивые последовательности `Sequence`
- [Exceptions](https://kotlinlang.org/docs/exceptions.html) — `try`/`catch`/`finally`, `runCatching`, `Result`, `require`, `check`, `assert`
- [Packages and Imports](https://kotlinlang.org/docs/packages.html) и [Visibility Modifiers](https://kotlinlang.org/docs/visibility-modifiers.html) — пакеты, импорты, модули (`internal`, `private`)
- [Generics: in, out, where](https://kotlinlang.org/docs/generics.html) — обобщённые типы, вариантность и `reified`
- [Collections Overview](https://kotlinlang.org/docs/collections-overview.html) — read-only (`List`, `Set`, `Map`) и изменяемые (`Mutable*`) коллекции
- [kotlin.io Standard Library API](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.io/) — работа с консолью (`readlnOrNull`) и файлами (`File`, `useLines`, `createTempFile`)

## Часть 3. Корутины, парадигмы, специфические конструкции и JVM
- [Coroutines Basics](https://kotlinlang.org/docs/coroutines-basics.html) и [Coroutine Context and Dispatchers](https://kotlinlang.org/docs/coroutine-context-and-dispatchers.html) — `suspend`, `runBlocking`, `launch`, `async`/`await`, диспетчеры
- [kotlinx.coroutines (GitHub)](https://github.com/Kotlin/kotlinx.coroutines) — официальная библиотека корутин Kotlin
- [Classes](https://kotlinlang.org/docs/classes.html), [Interfaces](https://kotlinlang.org/docs/interfaces.html) и [Delegation](https://kotlinlang.org/docs/delegation.html) — ООП, интерфейсы и делегирование `by`
- [Data Classes](https://kotlinlang.org/docs/data-classes.html), [Sealed Classes and Interfaces](https://kotlinlang.org/docs/sealed-classes.html), [Object Declarations](https://kotlinlang.org/docs/object-declarations.html)
- [Extensions](https://kotlinlang.org/docs/extensions.html) и [Operator Overloading](https://kotlinlang.org/docs/operator-overloading.html) — функции-расширения, `operator`, `infix`
- [K2 Compiler Migration Guide](https://kotlinlang.org/docs/k2-compiler-migration-guide.html) — архитектура компилятора K2
- [Inline Value Classes](https://kotlinlang.org/docs/inline-classes.html) и [Calling Kotlin from Java](https://kotlinlang.org/docs/java-to-kotlin-interop.html) — `@JvmInline value class`, боксинг, `@JvmStatic`
- [HotSpot Virtual Machine Garbage Collection Tuning Guide (JDK 21)](https://docs.oracle.com/en/java/javase/21/gctuning/) и [`System.gc()` Javadoc](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/System.html#gc()) — память JVM, G1/ZGC, `WeakReference`
