# Источники

- [Стандарты Scheme](https://standards.scheme.org/) — различия редакций и тексты стандартов.
- [R5RS](https://conservatory.scheme.org/schemers/Documents/Standards/R5RS/) — нормативная основа: области видимости, proper tail recursion, пары, promise, syntax-rules, продолжения и порты.
- [Запуск R5RS в Racket](https://docs.racket-lang.org/r5rs/running.html) — интерпретатор и DrRacket.
- [plt-r5rs](https://docs.racket-lang.org/r5rs/plt-r5rs.html) — командная строка и особенности реализации.
- [Scheme и Racket](https://docs.racket-lang.org/guide/standards.html) — границы совместимости.
- [Модули Racket](https://docs.racket-lang.org/guide/Module_Syntax.html) — устройство модулей, импорт через `require` и экспорт через `provide`.
- [Конкурентность в Racket](https://docs.racket-lang.org/guide/concurrency.html) — потоки и синхронизация.
- [Параллелизм в Racket](https://docs.racket-lang.org/guide/parallelism.html) — параллельные потоки, futures и places.
- [Устройство Racket CS](https://docs.racket-lang.org/inside/cs-overview.html) — ядро Chez Scheme и управление памятью.

Основные пояснения к примерам находятся в исходниках.

## Презентации

| Доклад | PowerPoint | PDF |
|---|---|---|
| 01. Основы языка и модель вычисления | [01.pptx](01/01.pptx) | [01.pdf](01/01.pdf) |
| 02. Данные, замыкания и память | [02.pptx](02/02.pptx) | [02.pdf](02/02.pdf) |
| 03. Макросы, управление выполнением и ввод данных | [03.pptx](03/03.pptx) | [03.pdf](03/03.pdf) |


# Примеры кода к презентациям по Scheme

Каждый файл — самостоятельная программа на Scheme R5RS, проверенная в Racket v9.3 [cs] на Windows. Ожидаемый вывод указан в комментариях. Ошибочные варианты закомментированы.

## Презентация 01

| Файл | Тема |
|---|---|
| [01_syntax.scm](01/src/01_syntax.scm) | Выражения, код и данные |
| [02_types.scm](01/src/02_types.scm) | Типы и точная арифметика |
| [03_scope.scm](01/src/03_scope.scm) | Лексическая область видимости |
| [04_control.scm](01/src/04_control.scm) | Условия и короткое замыкание |
| [05_functions.scm](01/src/05_functions.scm) | Процедуры как значения |
| [06_recursion.scm](01/src/06_recursion.scm) | Рекурсия и хвостовые вызовы |

## Презентация 02

| Файл | Тема |
|---|---|
| [01_pairs.scm](02/src/01_pairs.scm) | Пары, списки и разделение структуры |
| [02_collections.scm](02/src/02_collections.scm) | Векторы, строки и ассоциативные списки |
| [03_pipeline.scm](02/src/03_pipeline.scm) | Обработка коллекций без мутации |
| [04_closures.scm](02/src/04_closures.scm) | Замыкания и время жизни состояния |
| [05_memory.scm](02/src/05_memory.scm) | Ссылки, мутация и сборка мусора |
| [06_lazy.scm](02/src/06_lazy.scm) | Отложенное вычисление |

## Презентация 03

| Файл | Тема |
|---|---|
| [01_macros.scm](03/src/01_macros.scm) | Гигиенические макросы |
| [02_continuations.scm](03/src/02_continuations.scm) | Продолжение и досрочный выход |
| [03_resources.scm](03/src/03_resources.scm) | `dynamic-wind` и управление ресурсами |
| [04_errors.scm](03/src/04_errors.scm) | Проверка ввода и ошибки |
| [05_io.scm](03/src/05_io.scm) | Порты и чтение данных |
| [06_full_program.scm](03/src/06_full_program.scm) | Мини-программа по анализу оценок |

## Запуск

Установите [Racket](https://download.racket-lang.org/) и убедитесь, что `plt-r5rs` доступен в `PATH`. Откройте терминал в корне проекта, где находятся этот файл и папки `01`, `02` и `03`.

```powershell
plt-r5rs 01/src/01_syntax.scm
plt-r5rs 02/src/01_pairs.scm
plt-r5rs 03/src/01_macros.scm
```

В Windows без настройки `PATH` можно указать полный путь к `plt-r5rs.exe`.

```powershell
& "C:\Program Files\Racket\plt-r5rs.exe" "01/src/01_syntax.scm"
```

Пример чтения данных из стандартного ввода.

```powershell
'10 20 (hello Scheme)' | plt-r5rs 03/src/05_io.scm
```

Ожидаемый вывод — `(10 20 (hello scheme))`.
