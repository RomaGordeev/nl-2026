# Julia — презентация 03

Примеры кода соответствуют слайдам 2–17 презентации `03.pdf`.

## Структура

- `02_paradigms.jl` — парадигмы программирования в Julia;
- `03_structs.jl` — `struct` и `mutable struct`;
- `04_composition.jl` — абстрактные типы и композиция;
- `05_constructors.jl` — внешние и внутренние конструкторы;
- `06_interfaces.jl` — неформальные интерфейсы;
- `07_custom_iteration.jl` — собственный итерируемый тип `Squares`;
- `08_functional.jl` — `map`, `filter`, `reduce`;
- `09_do_blocks.jl` — `do`-блоки;
- `10_comprehensions.jl` — comprehensions и генераторы;
- `11_expr_ast.jl` — `Expr`, AST и `Meta.parse`;
- `12_macros.jl` — создание и использование макросов;
- `13_function_vs_macro.jl` — различия функций и макросов;
- `14_introspection.jl` — интроспекция и представления кода;
- `15_type_stability.jl` — стабильность типов и `@code_warntype`;
- `16_ccall.jl` — вызов C-функций через `@ccall` и `ccall`;
- `17_distributed.jl` — распределённые вычисления с `Distributed`;
- `main.jl` — последовательный запуск примеров.

## Запуск одного примера

Из каталога `03`:

```bash
julia src/07_custom_iteration.jl
```

## Запуск всех примеров

```bash
julia src/main.jl
```

`main.jl` запускает примеры в отдельных процессах Julia, поэтому одинаковые имена типов и функций из разных слайдов не конфликтуют.

## Distributed

Пример распределённых вычислений запускается отдельно:

```bash
julia src/17_distributed.jl
```

Также его можно включить в общий запуск:

```bash
julia src/main.jl --with-distributed
```

Для выполнения примера создаются два дополнительных worker-процесса, которые завершаются после выполнения программы.

## Источники

Список используемых материалов и разделов документации Julia находится в [`../references.md`](../references.md).
