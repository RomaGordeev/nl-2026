# Запуск примеров третьей части Odin

Каждый `.odin`-файл является самостоятельной программой с `package main`. Запускайте выбранный файл с флагом `-file`. В каталоге находятся несколько процедур `main`, поэтому собирать весь `src` как один пакет нельзя.

## Требования

Установите [Odin](https://odin-lang.org/docs/install/) и добавьте компилятор в `PATH`. Для Windows нужны MSVC и Windows SDK, для macOS нужны Xcode Command Line Tools. Linux требует подходящих инструментов компоновки и системной C-библиотеки.

```sh
odin version
```

## Команды из корня репозитория nl-2026

| Слайд | Файл | Команда |
|---|---|---|
| 3 | `01_recursion.odin` | `odin run 18-odin/03/src/01_recursion.odin -file` |
| 4 | `02_lambdas.odin` | `odin run 18-odin/03/src/02_lambdas.odin -file` |
| 5 | `03_assert.odin` | `odin run 18-odin/03/src/03_assert.odin -file` |
| 6 | `04_distinct.odin` | `odin run 18-odin/03/src/04_distinct.odin -file` |
| 7 | `05_memory.odin` | `odin run 18-odin/03/src/05_memory.odin -file` |
| 8 | `06_layout.odin` | `odin run 18-odin/03/src/06_layout.odin -file` |
| 9 | `07_packed.odin` | `odin run 18-odin/03/src/07_packed.odin -file` |
| 10 | `08_arrays.odin` | `odin run 18-odin/03/src/08_arrays.odin -file` |
| 11 | `09_matrix.odin` | `odin run 18-odin/03/src/09_matrix.odin -file` |
| 12 | `10_threads.odin` | `odin run 18-odin/03/src/10_threads.odin -file` |
| 13 | `11_paradigms.odin` | `odin run 18-odin/03/src/11_paradigms.odin -file` |
| 14–15 | `12_c_interop.odin` | `odin run 18-odin/03/src/12_c_interop.odin -file` |

На слайдах путь `03/src/...` указан относительно каталога `18-odin`. Команды внизу слайдов выполняются после перехода в него:

```sh
cd 18-odin
odin run 03/src/05_memory.odin -file
odin run 03/src/12_c_interop.odin -file
```

Для проверки без запуска замените `run` на `check`:

```sh
odin check 18-odin/03/src/05_memory.odin -file
```

## Особенности примеров

`05_memory.odin` освобождает указатель после `new(int)` через `defer free(ptr)`. Массив копируется по значению, поэтому изменение копии не меняет исходный массив.

`12_c_interop.odin` подключает системную C-библиотеку и печатает `C abs(-42) = 42`. Исходник содержит выбор библиотеки по ОС: `ucrtbase.lib` для Windows, `System.framework` для macOS, `c` для остальных платформ. Библиотека и инструменты компоновки должны присутствовать в целевой среде.

Листинги на слайдах сокращены для показа отдельных операций. Полные исходники содержат импорты, точку входа, проверки и дополнительные подписи вывода. Источники всех частей собраны в [references.md](../../references.md).
