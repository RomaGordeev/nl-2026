# Примеры Zig

Целевая версия исходников — **Zig 0.17.0**. Она закреплена в Dockerfile и
метаданных пакетов; это версия примеров, а не утверждение о последнем релизе.
Стабильный релиз на 13.11.2026 — **0.17.1**:
[официальный список выпусков](https://ziglang.org/download/index.json).

Команды ниже выполняются из корня репозитория `nl-2026`, если явно не указан
переход в другой каталог. Источники для трёх частей собраны в [references.md](references.md).

## Первая часть: локальный запуск и Docker

Проверка установленного компилятора и запуск реальных файлов:

```sh
zig version
zig run 16-zig/01/src/05_main.zig
zig run 16-zig/01/src/06_local_run.zig
```

Сборка образа с Zig 0.17.0 и запуск обоих примеров:

```sh
docker build --platform linux/amd64 --build-arg ZIG_VERSION=0.17.0 -f 16-zig/01/src/05_Dockerfile -t zig-course:0.17.0 16-zig/01/src
docker run --rm --platform linux/amd64 zig-course:0.17.0 zig run 05_main.zig
docker run --rm --platform linux/amd64 zig-course:0.17.0 zig run 06_local_run.zig
```

Контекст сборки — `16-zig/01/src`; внутри контейнера файлы находятся в `/app`.
Docker должен работать в режиме Linux containers. Образ рассчитан на x86_64.

В `01/src/14_context.zig` показана структура `Counter` с состоянием `value` и
методом `next`. Это способ заменить привычное замыкание с захватом окружения:
контекст хранится в полях и передаётся явно через `self: *Counter`.
Вызов `counter.next()` эквивалентен `Counter.next(&counter)`; метод сам по себе
не захватывает переменные внешней функции.

```sh
zig run 16-zig/01/src/14_context.zig
```

Ожидаемый вывод счётчика: `1`, `2`, `3` на отдельных строках.

## Вторая часть: общая сборка и множества

```sh
cd 16-zig/02/src
zig build run-all
zig build test-all
zig run 15_sets.zig
zig test 15_sets.zig
```

Оба общих шага включают `15_sets.zig`. Пустой `EnumSet` создаётся через
`std.EnumSet(Color).init(.{})`, пустой `StaticBitSet` — через
`var bits: std.StaticBitSet(64) = .empty`. Для обычного запуска HashMap получает
`std.heap.page_allocator`, а в тесте — `std.testing.allocator` с проверкой утечек.
Каталог `negative/` содержит намеренно ошибочные примеры и исключён из этих шагов.

Названия режимов сборки: **Debug**, **ReleaseSafe**, **ReleaseFast**,
**ReleaseSmall**. Например, из того же каталога:

```sh
zig build run-all -Doptimize=Debug
zig build run-all -Doptimize=ReleaseSafe
zig build run-all -Doptimize=ReleaseFast
zig build run-all -Doptimize=ReleaseSmall
```

## Третья часть

Самостоятельные примеры находятся в `03/src`. Например, из корня репозитория:

```sh
zig run 16-zig/03/src/01_threads.zig
zig run 16-zig/03/src/07_comptime.zig
zig run 16-zig/03/src/11_allocators.zig
```
