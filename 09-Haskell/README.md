# Haskell: презентации и запуск примеров

- [Часть 1. Основы языка](01/).
- [Часть 2. Типы и организация кода](02/).
- [Часть 3. Выполнение и взаимодействие](03/).
- [Источники всех трёх частей](references.md).

## Окружение и зависимости

Нужен GHC 9.0.1 или новее с `ghc`, `runghc` и `ghc-pkg`. Для сборки модульного примера через Cabal также нужен `cabal-install`. Установить инструменты можно через [GHCup](https://www.haskell.org/ghcup/).

Каждый файл `pNN_*.hs` содержит отдельный модуль `Main` и запускается самостоятельно. Все такие файлы нельзя собирать в один executable: их `Main` конфликтуют.

| Пакет | Где используется |
|---|---|
| `base` | Обе части: Prelude, исключения, консоль и файлы, MVar, Chan, GHC.Conc |
| `array` | Часть 2: `p08_array.hs` |
| `containers` | Часть 2: `p09_set_map.hs`, `p10_sequence.hs`, `p11_combined.hs` |
| `directory` | Часть 3: `p03_files.hs` |
| `stm` | Часть 3: `p07_stm_counter.hs`, `p08_stm_transfer.hs` |
| `deepseq` | Часть 3: `p10_laziness.hs` |

Эти пакеты присутствуют в использованной для проверки поставке GHC 9.0.1. Проверка своего окружения:

```text
ghc --version
ghc-pkg list
```

В выводе `ghc-pkg list` найдите перечисленные пакеты. В минимальной поставке отсутствующие пакеты нужно добавить в окружение сборки. Cabal-файл ниже описывает только модульный пример: ему требуется `base`, а остальные пакеты используются другими самостоятельными программами.

## Часть 2: запуск через runghc

Из корня `09-Haskell` перейдите в каталог исходников:

```text
cd 02/src
runghc -XHaskell2010 p01_maybe.hs
runghc -XHaskell2010 -i. p05_modules.hs
runghc -XHaskell2010 -package=array p08_array.hs
runghc -XHaskell2010 -package=containers p09_set_map.hs
runghc -XHaskell2010 -package=containers p10_sequence.hs
runghc -XHaskell2010 -package=containers p11_combined.hs
```

Остальные `pNN_*.hs` запускаются так же. `-i.` указывает, где искать локальные модули. Для запуска без перехода из `09-Haskell` используйте `runghc -XHaskell2010 -i02/src 02/src/p05_modules.hs`.

Пример `p05_modules.hs` использует файлы:

```text
02/src/p05_modules.hs
02/src/Lecture/Safe.hs
02/src/Lecture/Money.hs
```

Ожидаемый результат:

```text
Just 3
Just 12
Nothing
```

`p04_debug.hs` выводит сообщение `trace` в stderr. Для демонстрации `assert` не включайте `-fignore-asserts` и оптимизацию `-O`.

## Часть 2: сборка модульного примера через Cabal

Из корня `09-Haskell`:

```text
cd 02
cabal build exe:modules-demo
cabal run exe:modules-demo
```

В `02/lecture02.cabal` задан `hs-source-dirs: src`, главным файлом является `p05_modules.hs`, оба модуля `Lecture` перечислены в `other-modules`. Единственная библиотечная зависимость этого executable — `base >=4.15 && <5`. Файл `02/cabal.project` указывает на текущий пакет.

## Часть 3: запуск через runghc

Из корня `09-Haskell`:

```text
cd 03/src
runghc -XHaskell2010 p01_console.hs
runghc -XHaskell2010 p02_monads.hs
runghc -XHaskell2010 -package=directory p03_files.hs
runghc -XHaskell2010 p04_composition.hs
runghc -XHaskell2010 p05_threads.hs
runghc -XHaskell2010 p06_chan.hs
runghc -XHaskell2010 -package=stm p07_stm_counter.hs
runghc -XHaskell2010 -package=stm p08_stm_transfer.hs
runghc -XHaskell2010 p09_parallel.hs
runghc -XHaskell2010 -package=deepseq p10_laziness.hs
runghc -XHaskell2010 p11_strictness.hs
```

В `p01_console.hs` введите `Sasha`: программа напечатает `Hello, Sasha` и `5` в stdout, `done` в stderr. Файловый пример создаёт, перезаписывает и удаляет `haskell03-demo.txt` в текущем каталоге. Запускайте его там, где нет нужного файла с таким именем. В `p11_strictness.hs` расширение `BangPatterns` включено в самом исходнике.

`p07_stm_counter.hs` ожидает успешное завершение всех 100 рабочих действий и печатает `100`. `p08_stm_transfer.hs` печатает `(70,50)` и `right`. Внутри `transfer` отрицательная сумма вызывает исключение `IOError` через `throwSTM` до изменения счетов. При недостаточном балансе `check` вызывает `retry`: транзакция ждёт изменения прочитанных данных. Это разные ситуации, поэтому некорректная отрицательная сумма не превращается в бесконечное ожидание.

## Часть 3: компиляция для нескольких ядер

`runghc` подходит для демонстрации результатов, но для работы на нескольких ядрах используйте скомпилированный executable с `-threaded`. Например, из `03/src`:

```text
ghc -XHaskell2010 -O2 -threaded -rtsopts p09_parallel.hs -o parallel-demo
```

В PowerShell:

```powershell
.\parallel-demo.exe +RTS -N1 -s -RTS
.\parallel-demo.exe +RTS -N2 -s -RTS
```

В Linux/macOS используйте `./parallel-demo` вместо `.\parallel-demo.exe`. Оба запуска должны печатать `17711`. Пример маленький и показывает механизм `par`/`pseq`; он не обещает ускорения. Для измерения производительности увеличивают одинаковую нагрузку и повторяют сравнение. `-N2` задаёт два capability RTS, `-s` выводит статистику в stderr.

Аналогичная сборка STM-счётчика:

```text
ghc -XHaskell2010 -O0 -threaded -rtsopts -package stm p07_stm_counter.hs -o counter-demo
```

В PowerShell запустите `.\counter-demo.exe +RTS -N2 -RTS`, в Linux/macOS — `./counter-demo +RTS -N2 -RTS`.
