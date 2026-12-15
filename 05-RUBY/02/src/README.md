# Запуск примеров второй презентации

Используемая версия Ruby — 4.0.7. Команды выполнять в `02/src`.

```sh
ruby 11_duck_typing.rb
ruby 11_generics.rb
ruby 12_pattern_matching.rb
ruby 14_main.rb
bundle install
bundle exec ruby 15_colorize.rb
```

Gemfile и Gemfile.lock фиксируют colorize 1.1.0. Lockfile описывает разрешённую зависимость и версию Bundler 4.0.0; при необходимости установите её командой `gem install bundler -v 4.0.0`. Не используйте `bundle update` для воспроизведения примера.

В исполняемом Ruby нет синтаксиса объявления параметризованных типов. Duck typing позволяет работать с любыми объектами, поддерживающими необходимые методы. `11_generics.rbs` показывает отдельную статическую сигнатуру, а не исполняемый код. RBS сам по себе не проверяет типы при запуске Ruby.
