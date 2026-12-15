# Примеры кода к презентации 2 «Данные, коллекции и функции»

14 самостоятельных программ с `fn main()`, edition 2021, без внешних зависимостей. Целевая версия — Rust 1.99.1 (stable). Номер в имени файла совпадает с номером слайда.

| Файл | Слайд | Тема |
|---|---|---|
| 02_numbers_strings.rs | 2 | Числа и строки подробнее |
| 03_struct_enum.rs | 3 | Свои типы: `struct` и `enum` |
| 04_collections.rs | 4 | Коллекции: `Vec`, `HashMap`, `HashSet` |
| 05_iterators.rs | 5 | Итераторы: три способа и `next()` |
| 06_closures.rs | 6 | Замыкания и цепочки итераторов |
| 07_generics.rs | 7 | Generics: декларация и использование |
| 08_trait_bounds.rs | 8 | Trait bounds |
| 09_params.rs | 9 | Что происходит со `String` в функции |
| 10_ownership.rs | 10 | Ownership: у значения один владелец |
| 11_move.rs | 11 | Move: владение переходит |
| 12_copy_clone.rs | 12 | `Copy` и `Clone` |
| 13_borrowing.rs | 13 | Borrowing: `&T` и `&mut T` |
| 14_borrow_rules.rs | 14 | Правила borrowing |
| 15_drop_raii.rs | 15 | Ownership ≈ RAII, пользовательский `Drop` |

Запуск любого файла:

```
rustc --edition 2021 02_numbers_strings.rs -o 02_numbers_strings.exe
.\02_numbers_strings.exe
```

В Linux и macOS — `./02_numbers_strings`. Достаточно подставить имя нужного примера.
