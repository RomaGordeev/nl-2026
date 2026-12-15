# Запуск примеров первой презентации

Используемая версия — Ruby 4.0.7. Команды выполнять в `01/src`.

```sh
ruby -v
ruby main.rb
ruby 14_return_values.rb
ruby 15_recursion.rb
ruby 16_blocks.rb
ruby 17_closures.rb
ruby 06_console_input.rb
```

`main.rb` запускает все примеры со слайдов 6–17. Интерактивный ввод вынесен отдельно, чтобы пакетный запуск не ожидал ввода.

Docker:

```sh
docker build -t ruby-app .
docker run --rm ruby-app
docker run --rm ruby-app ruby 05_main.rb
docker run --rm -it ruby-app ruby 06_console_input.rb
```

`Dockerfile` фиксирует Ruby 4.0.7. Команда с `05_main.rb` выводит только Hello, Ruby!; запуск по умолчанию выполняет все демонстрации.
