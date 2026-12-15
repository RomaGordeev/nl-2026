# Mojo 1.2.0

| Часть | Слайды | Примеры с выводом |
| --- | --- | --- |
| 1. Основы языка | [01.pdf](01/01.pdf) | [24 программы](01/examples.ipynb) |
| 2. Структуры, трейты и ошибки | [02.pdf](02/02.pdf) | [10 программ](02/examples.ipynb) |
| 3. Коллекции, память и параллелизм | [03.pdf](03/03.pdf) | [14 программ](03/examples.ipynb) |

[Источники к презентациям](references.md)

## Окружение и запуск

В Linux или WSL выполните команды из корня репозитория. Для установки нужен uv. Два примера параллельных вычислений используют библиотеку и среду исполнения MAX версии 26.7.0.

```bash
cd 11-mojo
uv venv --python 3.14 .venv
source .venv/bin/activate
uv pip install "mojo==1.2.0" "max-core==26.7.0" jupyterlab
mojo --version
jupyter lab
```

Откройте `examples.ipynb` в папке нужной части и выберите **Run All Cells**. Ядро Python 3 читает исходник из `src` и вызывает `mojo run` для каждой программы. В примере консольного ввода ячейка передаёт имя через стандартный ввод. Файловый пример пишет во временный каталог.

## Запуск из терминала

В активированном окружении, из каталога `11-mojo`:

```bash
mojo run 01/src/17_grade.mojo
printf 'Анна\n' | mojo run 01/src/07_input.mojo
mojo run 01/src/07_args.mojo первый второй
mojo run 02/src/11_modules/main.mojo
mojo run 02/src/12_packages/main.mojo
mojo run 03/src/15_parallelize.mojo
```

Для сборки заранее (AOT) и запуска отдельного исполняемого файла:

```bash
mojo build 01/src/05_hello.mojo -o /tmp/hello-mojo
/tmp/hello-mojo
```

При `mojo run` компилятор генерирует машинный код во время запуска (JIT). При `mojo build` машинный код записывается в исполняемый файл для целевой платформы. Для запуска бинарника отдельная виртуальная машина Mojo не требуется. Программе могут понадобиться динамические библиотеки, а примеру импорта Python — среда Python.

## Проверка всех примеров

Проверено в Linux под WSL на Mojo 1.2.0 (2016d0cd). Чтобы повторить прогон из каталога `11-mojo`, выполните в Bash:

```bash
(
  set -e
  root="$PWD"
  work=$(mktemp -d)
  cd "$work"
  for file in "$root"/{01,02,03}/src/[0-9]*.mojo "$root"/02/src/*/main.mojo; do
    printf '%s\n' "${file#"$root"/}"
    printf 'Анна\n' | mojo run "$file"
  done
)
```

Файлы `errors.mojo`, `mymodule.mojo` и `__init__.mojo` проверяются через программы, которые их импортируют. В примере с гонкой значение обычного счётчика может меняться от запуска к запуску. Атомарный счётчик должен дать 1 000 000.
