# Язык программирования D

## Требования

- Язык: D2.
- Компилятор: DMD со стандартной библиотекой Phobos.
- Версия компилятора, использованная для проверки примеров: `DMD64 D Compiler v2.113.0`.

Для определения версии установленного компилятора:

```bash
dmd --version
```

## Часть 1. Основы синтаксиса и запуск

Команды из корня `12-D`:

```bash
cd 01/src
rdmd hello.d
rdmd grades.d
```

Альтернативный запуск с помощью DMD:

```bash
dmd -run hello.d
dmd -run grades.d
```

## Часть 2. Структуры данных и организация кода

Из корня `12-D`:

```bash
cd 02/src
rdmd students.d
rdmd fileio.d
rdmd -I. modules_demo.d
dmd -unittest -run unittest_demo.d
```

## Часть 3. Память и параллельное программирование

Из корня `12-D`:

```bash
cd 03/src
rdmd parallel_project.d
```

## Источники

[Список источников](references.md)
