# Примеры кода к презентации 3 «От владения к реальным программам»

14 самостоятельных программ с `fn main()` плюс отдельный Cargo-проект. Edition 2021, без внешних зависимостей. Целевая версия — Rust 1.99.1 (stable). Номер в имени файла совпадает с номером слайда.

| Файл | Слайд | Тема |
|---|---|---|
| 02_ownership_functions.rs | 2 | Владение и функции: отдать, вернуть, одолжить |
| 03_struct_refs.rs | 3 | Ссылки в структурах |
| 04_collection_refs.rs | 4 | Ссылки на элементы коллекций |
| 05_lifetimes.rs | 5 | Lifetimes |
| 06_memory.rs | 6 | Управление памятью: стек, куча, `Box`/`Rc`/`Arc` |
| 07_option_result.rs | 7 | `Option` и `Result`: `match` и `if let` |
| 08_question_mark.rs | 8 | Оператор `?` |
| 09_traits.rs | 9 | Traits: общее поведение |
| 10_modules.rs | 10 | Модули, crates, packages и Cargo |
| 11_oop.rs | 11 | ООП, ФП и протоколы в Rust |
| 12_io.rs | 12 | Ввод-вывод: консоль и файлы |
| 13_concurrency.rs | 13 | Потоки, `Arc<Mutex>`, каналы |
| 14_macros.rs | 14 | Макросы |
| cargo_demo/ | 10 | Cargo-проект: модуль `geometry`, lib + bin и тест |

Запуск любого файла:

```
rustc --edition 2021 02_ownership_functions.rs -o 02_ownership_functions.exe
.\02_ownership_functions.exe
```

В Linux и macOS — `./02_ownership_functions`. Достаточно подставить имя нужного примера.

`12_io.rs` читает и создаёт `notes.txt` в текущем каталоге, поэтому запускать его нужно из `03/src`.

## Cargo-проект

```
cd cargo_demo
cargo test
cargo run
```

`cargo test` проверяет `geometry::dist` на тройке 3–4–5, `cargo run` печатает `dist = 5`.
