# Источники


- [«Язык программирования Rust»](https://doc.rust-lang.ru/book/) — официальный перевод The Book. Если начинать с одной ссылки, то с этой.
- [«Rust на примерах»](https://doc.rust-lang.ru/stable/rust-by-example/index.html) — короткие примеры почти на каждую конструкцию; удобно держать открытым рядом с редактором.
- [rustycrate.ru](https://rustycrate.ru/) — русскоязычное сообщество. На странице [«Книги»](https://rustycrate.ru/books.html) лежат переводы «Растономикона» и книжки по макросам, там же ссылки на форум и чаты.
- [Microsoft Learn: серия для начинающих](https://learn.microsoft.com/ru-ru/shows/beginners-series-to-rust/) — видео на русском; полезно, если текст читать не хочется.
- [Хабр: Rust](https://habr.com/ru/hubs/rust/) — статьи практиков. Смотреть после базы, иначе часть терминов провисает.

## Официальная документация

- [The Book](https://doc.rust-lang.org/book/) — главный учебник. Русский перевод — выше.
- [Rust by Example](https://doc.rust-lang.org/rust-by-example/) — примеры с запуском.
- [Standard library](https://doc.rust-lang.org/std/) — искать конкретный тип или трейт: `Vec`, `Option`, `Drop`, `Arc`.
- [The Rust Reference](https://doc.rust-lang.org/reference/) — формальное описание языка; сюда идут, когда нужен точный ответ, а не «обычно так».
- [The Cargo Book](https://doc.rust-lang.org/cargo/) — пакеты, зависимости, тесты.
- [The rustc Book](https://doc.rust-lang.org/rustc/) — компилятор и его ключи.
- [The Edition Guide](https://doc.rust-lang.org/edition-guide/) — чем редакции 2015/2018/2021/2024 отличаются друг от друга.
- [The Rustonomicon](https://doc.rust-lang.org/nomicon/) — unsafe и внутренности; не для первого чтения.
- [Playground](https://play.rust-lang.org/) — проверить пример без установки.
- [rustup](https://rustup.rs/) — поставить и переключать toolchain.
- [Docker-образ rust](https://hub.docker.com/_/rust) — запуск без локальной установки.

## Часть 1. «Как выглядит Rust»

Для синтаксиса хватает The Book и «Rust на примерах»; по-русски — официальный перевод. Для слайда про запуск — rustup, Playground и Docker. История и редакции — [блог Rust](https://blog.rust-lang.org/), [Rust Forge](https://forge.rust-lang.org/) и [Edition Guide](https://doc.rust-lang.org/edition-guide/).

## Часть 2. «Данные, коллекции и функции»

Владение, заимствование и `Drop` — The Book и «Rust на примерах». Если ownership не заходит с первого раза, помогает [Brown Rust Book](https://rust-book.cs.brown.edu/): те же главы, но с интерактивными вопросами и визуализациями (на английском). Коллекции и итераторы — [std](https://doc.rust-lang.org/std/) и [Rust by Example](https://doc.rust-lang.org/rust-by-example/). Про `Drop` и RAII — [std::ops::Drop](https://doc.rust-lang.org/std/ops/trait.Drop.html) и [Reference: Destructors](https://doc.rust-lang.org/reference/destructors.html). Для практики — [Rustlings](https://github.com/rust-lang/rustlings).

## Часть 3. «От владения к реальным программам»

Lifetimes, `Option`/`Result`, трейты и модули — The Book (русский перевод вполне подходит). Пакеты, Cargo и тесты — [Cargo Book](https://doc.rust-lang.org/cargo/). Ввод-вывод — [std::fs](https://doc.rust-lang.org/std/fs/) и [std::io](https://doc.rust-lang.org/std/io/); потоки и синхронизация — [std::thread](https://doc.rust-lang.org/std/thread/) и [std::sync](https://doc.rust-lang.org/std/sync/). Макросы — The Book и [Reference](https://doc.rust-lang.org/reference/); по-русски есть [«Маленькая книжка по макросам»](https://github.com/ruRust/tlborm). Unsafe и память — [Rustonomicon](https://doc.rust-lang.org/nomicon/), есть [перевод](https://github.com/ruRust/rustonomicon).
