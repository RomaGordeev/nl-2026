# Scala — команда 4

Три презентации и исходные примеры к ним.

## Среда

- JDK 21 (проверено: Oracle JDK 21.0.9).
- Scala CLI 1.19.0, команда `scala-cli` доступна в PATH.
- Scala **3.3.6**, версия задана в `project.scala`. Версия Scala по умолчанию в Scala CLI не используется.

Рабочая папка для **всех** команд ниже — `04-scala`:

```powershell
cd E:\prog\nl-2026\04-scala
java -version
scala-cli version
```

Если репозиторий находится в другом месте, замените путь в `cd`.
На этом компьютере Scala CLI уже скачан. Если команда `scala-cli` не найдена,
добавьте его каталог в PATH текущего окна PowerShell:

```powershell
$env:Path = "E:\prog\npl-labs-tools\scala-cli-1.19.0;$env:Path"
scala-cli version
```

При первом запуске Scala CLI скачивает компилятор и стандартную библиотеку; нужен интернет.
`--jvm system` использует установленный JDK 21, `--server=false` запускает компиляцию без Bloop.

Примеры запускаются отдельно: в разных файлах повторяются имена функций и классов.
В каждой команде передаётся `project.scala`, чтобы применялась фиксированная версия Scala.

## 01. Базовый синтаксис

[Презентация](01/01.pdf)

```powershell
scala-cli run project.scala 01/src/01-Hello.scala --jvm system --server=false
scala-cli run project.scala 01/src/02_VariablesTypes.scala --jvm system --server=false
scala-cli run project.scala 01/src/03_Conditions.scala --jvm system --server=false
scala-cli run project.scala 01/src/04_LoopsIterators.scala --jvm system --server=false
scala-cli run project.scala 01/src/05_Collections.scala --jvm system --server=false
scala-cli run project.scala 01/src/06_Functions.scala --jvm system --server=false
scala-cli run project.scala 01/src/07_Scope.scala --jvm system --server=false
scala-cli run project.scala 01/src/08_ConsoleIO.scala --jvm system --server=false
scala-cli run project.scala 01/src/09_FileIO.scala --jvm system --server=false
scala-cli run project.scala 01/src/10_FinalDemo.scala --jvm system --server=false
```

Для `08_ConsoleIO.scala` введите имя `Anna` и возраст `21` по очереди. Результат: приветствие и возраст в следующем году — `22`.

## 02. Структура программы

[Презентация](02/02.pdf)

```powershell
scala-cli run project.scala 02/src/01_Functions.scala --jvm system --server=false
scala-cli run project.scala 02/src/02_Recursion.scala --jvm system --server=false
scala-cli run project.scala 02/src/03_Closures.scala --jvm system --server=false
scala-cli run project.scala 02/src/04_HigherOrder.scala --jvm system --server=false
scala-cli run project.scala 02/src/05_Classes.scala --jvm system --server=false
scala-cli run project.scala 02/src/06_ObjectsCompanion.scala --jvm system --server=false
scala-cli run project.scala 02/src/07_CaseClasses.scala --jvm system --server=false
scala-cli run project.scala 02/src/08_Traits.scala --jvm system --server=false
scala-cli run project.scala 02/src/09_PatternMatchingObjects.scala --jvm system --server=false
scala-cli run project.scala 02/src/10_Generics.scala --jvm system --server=false
scala-cli run project.scala 02/src/11_Option.scala --jvm system --server=false
scala-cli run project.scala 02/src/12_OrganizationDemo.scala 02/src/presentation --jvm system --server=false
scala-cli run project.scala 02/src/13_CollectionsDeeper.scala --jvm system --server=false
scala-cli run project.scala 02/src/14_Ownership.scala --jvm system --server=false
scala-cli run project.scala 02/src/15_Scala3Specific.scala --jvm system --server=false
scala-cli run project.scala 02/src/16_FinalDemo.scala --jvm system --server=false
```

## 03. Ошибки, конкурентность, JVM и память

[Презентация](03/03.pdf)

```powershell
scala-cli run project.scala 03/src/01_Exceptions.scala --jvm system --server=false
scala-cli run project.scala 03/src/02_TryEither.scala --jvm system --server=false
scala-cli run project.scala 03/src/03_AssertRequire.scala --jvm system --server=false
scala-cli run project.scala 03/src/04_UsingResources.scala --jvm system --server=false
scala-cli run project.scala 03/src/05_FutureBasics.scala --jvm system --server=false
scala-cli run project.scala 03/src/06_FutureComposition.scala --jvm system --server=false
scala-cli run project.scala 03/src/07_SharedState.scala --jvm system --server=false
scala-cli run project.scala 03/src/08_JvmMemory.scala --jvm system --server=false
scala-cli run project.scala 03/src/09_FinalDemo.scala --jvm system --server=false
```

## Данные и проверка результата

Входные файлы уже находятся в репозитории; создавать их вручную не нужно.
Все пути считаются от рабочей папки `04-scala`.

| Пример | Вход | Результат |
| --- | --- | --- |
| `01/src/01-Hello.scala` | — | `Hello, Scala!` |
| `01/src/09_FileIO.scala` | `01/src/data/numbers.txt` | Вывод чисел и файл `01/src/data/result.txt` |
| `01/src/10_FinalDemo.scala` | `01/src/data/numbers.txt` | Среднее `75.75`, сдали `3 of 4`, файл `01/src/data/summary.txt` |
| `02/src/12_OrganizationDemo.scala` | Учебные данные в `StudentRepository` | Все: Anna, Bob, Max; сдали: Anna и Bob |
| `03/src/04_UsingResources.scala` | `03/src/data/students.csv` | Строки CSV, ресурс закрывается через `Using` |
| `03/src/05_FutureBasics.scala` | — | `Result = 25` |
| `03/src/06_FutureComposition.scala` | — | `student-1: 71`, `List(71, 72, 73)` |
| `03/src/07_SharedState.scala` | — | `Safe counter = 1000`; небезопасный счётчик может отличаться между запусками |
| `03/src/09_FinalDemo.scala` | `03/src/data/students.csv` | `03/src/data/summary.txt` и `03/src/data/passed.txt`; среднее `75.75`, 4 студента, сдали Anna, Bob, Kate |

В первом итоговом примере формат `f"%.2f"` зависит от локали JVM: среднее может отображаться как `75,75` вместо `75.75`. Значение одинаковое.

Просмотр созданных отчётов:

```powershell
Get-Content 01/src/data/summary.txt
Get-Content 03/src/data/summary.txt
Get-Content 03/src/data/passed.txt
```

Результаты запусков и служебные папки Scala CLI исключены из Git через `.gitignore`.

## Учебные упрощения

В примерах `05_FutureBasics.scala` и `06_FutureComposition.scala` вызовы `Thread.sleep` имитируют ожидание внешней операции. Они обёрнуты в `scala.concurrent.blocking`, чтобы уведомить `ExecutionContext` о блокировке. Это не превращает `sleep` в неблокирующую операцию.
`Await.result` используется для вывода результата короткой консольной программы. В сервисе блокирующие операции требуют отдельного решения по выполнению и ожиданию.

Полный многофайловый пример пакетов находится в `02/src/presentation`: модель `Student`, хранилище `StudentRepository`, сервис `StudentService`. Сервис экспортирует `repo.findAll`, а `passed` оставляет оценки от 60.

[Использованные материалы](references.md)
