# Источники к трём частям презентации Odin

Список связывает темы презентаций с официальной документацией языка и стандартной библиотеки. Веб-страницы проверены 4 декабря 2026 года. Документация на сайтах обновляется, поэтому сигнатуры библиотечных процедур следует сверять с установленным компилятором.

## Общие источники

- [Официальный сайт Odin](https://odin-lang.org/): назначение языка, примеры применения и проекты.
- [Обзор языка](https://odin-lang.org/docs/overview/): синтаксис, типы, процедуры, управление памятью и foreign system.
- [FAQ](https://odin-lang.org/docs/faq/): устройство языка, пакеты и принятые проектные решения.
- [Установка и требования к инструментам](https://odin-lang.org/docs/install/): установка компилятора, требования Windows, Linux и macOS.
- [Исходники компилятора и библиотек](https://github.com/odin-lang/Odin): реализация языка, примеры и история изменений.

## Часть 1. Основы языка

Материалы: `01/01.pdf`, примеры в `01/src`.

| Темы | Источник |
|---|---|
| История языка и области применения | [FAQ](https://odin-lang.org/docs/faq/), [игры на Odin](https://odin-lang.org/games/), [проекты на Odin](https://odin-lang.org/showcase/) |
| Установка, сборка и запуск | [Getting Started](https://odin-lang.org/docs/install/), [Odin dev-2026-10](https://github.com/odin-lang/Odin/releases/tag/dev-2026-10), [OLS](https://github.com/DanielGavin/ols) |
| Объявления, строки и операторы | [Overview](https://odin-lang.org/docs/overview/) |
| Размеры типов и преобразования | [Basic types](https://odin-lang.org/docs/overview/#basic-types), [Implicit type conversions](https://odin-lang.org/docs/overview/#implicit-type-conversions), [размер `int` в FAQ](https://odin-lang.org/docs/faq/#what-is-the-size-of-int) |
| Условия, циклы, процедуры и defer | [Overview: Control flow statements, Procedures](https://odin-lang.org/docs/overview/) |
| Массивы, срезы, map, структуры, enum, union и указатели | [Overview: Advanced types](https://odin-lang.org/docs/overview/) |
| Выделение и освобождение памяти | [base:runtime](https://pkg.odin-lang.org/base/runtime/), [core:mem](https://pkg.odin-lang.org/core/mem/) |
| Консоль и форматирование | [core:fmt](https://pkg.odin-lang.org/core/fmt/), [core:bufio](https://pkg.odin-lang.org/core/bufio/) |
| Чтение и запись файлов | [core:os](https://pkg.odin-lang.org/core/os/), [файловые процедуры в dev-2026-10](https://github.com/odin-lang/Odin/blob/dev-2026-10/core/os/file_util.odin) |
| Разбор чисел и обработка строк в итоговом примере | [core:strconv](https://pkg.odin-lang.org/core/strconv/), [core:strings](https://pkg.odin-lang.org/core/strings/) |

## Часть 2. Пакеты, обобщения и управление памятью

Материалы: `02/02.pdf`, примеры и описание проверок в `02/src/README.md` на ветке `feat/odin-part-2`. Ветка третьей части может ещё не содержать каталог `02`.

| Темы | Источник |
|---|---|
| Пакеты, импорт, закрытые имена и организация файлов | [Overview: Packages](https://odin-lang.org/docs/overview/), [FAQ](https://odin-lang.org/docs/faq/) |
| when, платформенные условия и директивы сборки | [Overview: when statement и Conditional compilation](https://odin-lang.org/docs/overview/) |
| Параметрический полиморфизм, $T, where и параметризованный Stack | [Overview: Parametric polymorphism](https://odin-lang.org/docs/overview/) |
| Проверка свойств типов в ограничениях | [base:intrinsics](https://pkg.odin-lang.org/base/intrinsics/) |
| context, аллокаторы, арена и учёт выделений | [Overview: Implicit context system](https://odin-lang.org/docs/overview/), [core:mem](https://pkg.odin-lang.org/core/mem/) |
| Временное форматирование и копирование строк | [core:fmt](https://pkg.odin-lang.org/core/fmt/), [core:strings](https://pkg.odin-lang.org/core/strings/) |
| AoS, SoA, массивы с индексом enum и bit_set | [Overview: Structs, Enumerated arrays, Bit sets](https://odin-lang.org/docs/overview/) |

Вторая презентация указывает версию `dev-2026-11a`. Сведения о проведённых запусках и версии компилятора сохранены в её `src/README.md`. Эта запись фиксирует версию исходных материалов и не означает повторного запуска примеров при подготовке данного списка.

## Часть 3. Продвинутые конструкции и системное программирование

Материалы: `03/03.pdf`, редактируемая версия `03/03.pptx`, примеры в `03/src`. Команды запуска приведены в `03/src/README.md`.

| Слайды | Темы | Источник |
|---|---|---|
| 3–4 | Рекурсия, процедуры как значения и анонимные процедуры | [Overview: Procedures](https://odin-lang.org/docs/overview/), [FAQ](https://odin-lang.org/docs/faq/) |
| 5 | assert и #assert | [Overview](https://odin-lang.org/docs/overview/), [base:runtime](https://pkg.odin-lang.org/base/runtime/) |
| 6 | distinct и явные преобразования | [Overview: Distinct types, Type conversion](https://odin-lang.org/docs/overview/) |
| 7 | new, free, копирование и время жизни памяти | [base:runtime: new и free](https://pkg.odin-lang.org/base/runtime/), [core:mem](https://pkg.odin-lang.org/core/mem/) |
| 8–9 | size_of, align_of, раскладка структур и #packed | [Overview: Structs](https://odin-lang.org/docs/overview/) |
| 10–11 | Операции над массивами, swizzle и matrix | [Overview: Array programming, Matrix type](https://odin-lang.org/docs/overview/) |
| 12 | Создание, запуск, ожидание и уничтожение потока | [core:thread](https://pkg.odin-lang.org/core/thread/) |
| 13 | Процедурная модель и нативная компиляция | [FAQ](https://odin-lang.org/docs/faq/), [официальный сайт](https://odin-lang.org/) |
| 14–15 | foreign import, системные библиотеки и соглашение вызова C | [Overview: Foreign system](https://odin-lang.org/docs/overview/), [Binding to C](https://odin-lang.org/news/binding-to-c/) |
| 15 | Тип c.int | [core:c](https://pkg.odin-lang.org/core/c/) |
| 15 | Функция C abs и диапазон результата | [Microsoft Learn: abs](https://learn.microsoft.com/en-us/cpp/c-runtime-library/reference/abs-labs-llabs-abs64?view=msvc-170) |

Для указателя, полученного через `new(int)`, пример использует `free(ptr)`. Документация `base:runtime` описывает `free` для указателей и `delete` для встроенных контейнеров.

В `12_c_interop.odin` используется системная функция `abs(-42)` с результатом `42`. Windows подключает `system:ucrtbase.lib`, macOS подключает `system:System.framework`, остальные платформы в примере используют `system:c`. Отдельный C-файл и сборка собственного архива для этого примера не требуются.
