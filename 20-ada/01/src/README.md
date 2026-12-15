# Примеры к первой презентации по Ada

Команды ниже выполняются из каталога `20-ada/01/src`. Для локальной сборки подойдёт Ubuntu 24.04 с GNAT. На Windows те же команды работают в Ubuntu 24.04 под WSL.

```bash
sudo apt update
sudo apt install gnat
gnatmake -gnat2022 -gnata hello.adb
./hello
gnatmake -gnat2022 -gnata temperature_demo.adb
./temperature_demo 22
./temperature_demo 101
gnatmake -gnat2022 -gnata features_demo.adb
./features_demo
```

`hello` выводит `Hello, Ada!`. `temperature_demo 22` выводит `NORMAL`. Для `101` и `abc` программа выводит `Expected an integer in -50 .. 100` и завершает работу с кодом ошибки. Границы комфортного диапазона `18` и `26` дают `NORMAL`, соседние значения `17` и `27` дают `COLD` и `HOT`.

`features_demo` выводит:

```text
Reading 1: COLD
Reading 2: NORMAL
Reading 3: HOT
Factorial: 24
Comfortable: 1
```

Чтобы увидеть ошибку типов, временно замените инициализатор `To_Fahrenheit (Room)` для `Room_F` на `Room` в `features_demo.adb`. GNAT сообщит, что ожидал `Fahrenheit`, а получил `Celsius`.

## Запуск в Docker

```bash
docker build -t ada-01 .
docker run --rm ada-01
docker run --rm ada-01 ./temperature_demo 22
docker run --rm ada-01 ./features_demo
```

## Запуск в браузере

Откройте [OneCompiler для Ada](https://onecompiler.com/ada) и посмотрите, как называется процедура в шаблоне. Вставьте содержимое `hello.adb` в редактор. Используйте имя из шаблона в строках `procedure Hello is` и `end Hello;`, затем нажмите **Run**. Этому примеру достаточно режима Ada 2012, который указывает OneCompiler.
