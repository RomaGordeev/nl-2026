# Источники к трём презентациям по Zig

Материалы: `01/01.pdf`, `02/02.pdf`, `03/03.pdf` и исходники в каталогах `src`.
Ссылки на справочник и стандартную библиотеку закреплены за целевой версией
примеров **0.17.0**. Список релизов проверен 9 декабря 2026 года; стабильная
версия на указанную в замечаниях дату 13 ноября 2026 года — **0.17.1**.

## Общие источники

- [Официальный сайт Zig](https://ziglang.org/): назначение языка и проекты.
- [Обзор языка](https://ziglang.org/learn/overview/): основные свойства и примеры.
- [Список выпусков и архивов компилятора](https://ziglang.org/download/index.json): версии, даты, платформы и контрольные суммы.
- [Справочник языка Zig 0.17.0](https://ziglang.org/documentation/0.17.0/).
- [Стандартная библиотека Zig 0.17.0](https://ziglang.org/documentation/0.17.0/std/).
- [Руководство по системе сборки](https://ziglang.org/learn/build-system/): сборка, модули, зависимости и запуск тестов. Руководство обновляется; API нужно сверять с целевой версией компилятора.

## Часть 1. Основы языка и запуск программ

| Темы и примеры | Источники |
|---|---|
| Назначение, установка, версии, запуск (`05_main.zig`, `06_local_run.zig`, `05_Dockerfile`) | [Обзор](https://ziglang.org/learn/overview/), [архивы компилятора](https://ziglang.org/download/index.json), [Hello World](https://ziglang.org/documentation/0.17.0/#Hello-World) |
| Типы, операции, преобразования, область видимости (`07`–`10`) | [Справочник языка](https://ziglang.org/documentation/0.17.0/): Values, Integers, Floats, Operators, Casting, Variables |
| Память, указатели (`11_memory.zig`) | [Pointers](https://ziglang.org/documentation/0.17.0/#Pointers), [Memory](https://ziglang.org/documentation/0.17.0/#Memory) |
| Функции, рекурсия, явный контекст (`12`–`14`) | [Functions](https://ziglang.org/documentation/0.17.0/#Functions), [struct](https://ziglang.org/documentation/0.17.0/#struct) — поля состояния и метод с параметром `self` |
| Условия, циклы, итераторы, блоки (`15`–`18`) | [Справочник языка](https://ziglang.org/documentation/0.17.0/): if, switch, while, for, Blocks |
| Консоль и файлы (`19_console.zig`, `20_files.zig`) | [Стандартная библиотека](https://ziglang.org/documentation/0.17.0/std/): `std.process.Init`, `std.Io`, `std.Io.File`, `std.Io.Dir` |

## Часть 2. Ошибки, модули, обобщения и коллекции

| Темы и примеры | Источники |
|---|---|
| Ошибки, `try`, `catch`, `defer`, `errdefer`, утверждения (`01`–`03`) | [Errors](https://ziglang.org/documentation/0.17.0/#Errors), [defer](https://ziglang.org/documentation/0.17.0/#defer), [Zig Test](https://ziglang.org/documentation/0.17.0/#Zig-Test), [библиотека](https://ziglang.org/documentation/0.17.0/std/): `std.debug`, `std.testing` |
| Пространства имён, импорты, модули, пакеты, публичный API (`04`–`07`, `19`, `build.zig`, `build.zig.zon`) | [Справочник языка](https://ziglang.org/documentation/0.17.0/): Namespace, `@import`; [система сборки](https://ziglang.org/learn/build-system/); [библиотека](https://ziglang.org/documentation/0.17.0/std/): `std.Build` |
| Экспорт и C ABI (`08_export.zig`) | [Functions](https://ziglang.org/documentation/0.17.0/#Functions), [C](https://ziglang.org/documentation/0.17.0/#C) |
| Обобщения, `comptime`, стек (`09`, `10`) | [comptime](https://ziglang.org/documentation/0.17.0/#comptime), [Functions](https://ziglang.org/documentation/0.17.0/#Functions) |
| Массивы, срезы и ArrayList (`11`, `12`) | [Arrays](https://ziglang.org/documentation/0.17.0/#Arrays), [Slices](https://ziglang.org/documentation/0.17.0/#Slices), [библиотека](https://ziglang.org/documentation/0.17.0/std/): `std.ArrayList` |
| Карты, множества, подсчёт слов (`13`–`16`) | [Стандартная библиотека](https://ziglang.org/documentation/0.17.0/std/): `std.AutoHashMap`, `std.StringHashMap`, `std.EnumSet`, `std.StaticBitSet`, `std.mem` |
| Режимы Debug, ReleaseSafe, ReleaseFast, ReleaseSmall | [Справочник языка](https://ziglang.org/documentation/0.17.0/): Build Mode; [система сборки](https://ziglang.org/learn/build-system/): Standard Configuration Options |

## Часть 3. Системное программирование и память

| Темы и примеры | Источники |
|---|---|
| Потоки, синхронизация, атомики, задачи (`01`–`03`) | [Стандартная библиотека](https://ziglang.org/documentation/0.17.0/std/): `std.Thread`, `std.Io.Mutex`, `std.atomic.Value`, `std.Io.async`, `std.Io.concurrent` |
| Структуры, объекты, протоколы и таблицы функций (`04`, `05`) | [struct](https://ziglang.org/documentation/0.17.0/#struct), [Pointers](https://ziglang.org/documentation/0.17.0/#Pointers), [Functions](https://ziglang.org/documentation/0.17.0/#Functions) |
| Функции как параметры и вычисления при компиляции (`06`, `07`) | [Functions](https://ziglang.org/documentation/0.17.0/#Functions), [comptime](https://ziglang.org/documentation/0.17.0/#comptime) |
| Раскладка данных, выравнивание и SIMD (`08_layout_simd.zig`) | [struct](https://ziglang.org/documentation/0.17.0/#struct), [Vectors](https://ziglang.org/documentation/0.17.0/#Vectors) |
| Нативная компиляция (`09_native.zig`) | [Обзор языка](https://ziglang.org/learn/overview/), [система сборки](https://ziglang.org/learn/build-system/) |
| Управление памятью и аллокаторы (`10_memory.zig`, `11_allocators.zig`) | [Memory](https://ziglang.org/documentation/0.17.0/#Memory), [библиотека](https://ziglang.org/documentation/0.17.0/std/): `std.mem.Allocator`, `std.heap.ArenaAllocator`, `std.heap.FixedBufferAllocator` |
