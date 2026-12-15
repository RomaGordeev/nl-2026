# Julia — презентация 01

Примеры соответствуют слайдам 5–16 презентации `01.pdf`. Дополнительно приведены короткие примеры консольного ввода и коллекции `Set`.

## Структура

- `05_jit.jl` — JIT и первый вызов;
- `06_run_commands.txt` — команды запуска;
- `07_Dockerfile` — Docker-образ с Julia 1.11;
- `08_hello.jl`, `08_console_input.jl` — первая программа и консольный ввод;
- `09_types.jl`, `10_operations.jl`, `11_conversion.jl` — типы, операции, преобразования;
- `12_collections.jl`, `12_set.jl` — коллекции и множество `Set`;
- `13_scope_demo.jl`, `13_hard_local.jl` — области видимости и `let`;
- `14_functions.jl` — функции;
- `15_multiple_dispatch.jl` — множественная диспетчеризация;
- `16_broadcasting.jl` — broadcasting;
- `main.jl` — запуск основных примеров.

## Локальный запуск

Перейти в **`08-Julia/01/src`** и выполнить:

```bash
julia --version
julia 08_hello.jl
julia main.jl
```

Интерактивный пример чтения имени запускается отдельно, чтобы общий запуск не ожидал ввода:

```bash
julia 08_console_input.jl
```

## Запуск в Docker

В той же папке `08-Julia/01/src`:

```bash
docker build -f 07_Dockerfile -t julia-app .
docker run --rm julia-app
```

Для интерактивного REPL:

```bash
docker run --rm -it julia:1.11
```

В презентации и Dockerfile **используется версия Julia 1.11**.

## Источники

Список литературы и документации: [`../references.md`](../references.md).
