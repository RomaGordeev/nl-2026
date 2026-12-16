# Источники учебного курса Swift

## Общие источники
- The Swift Programming Language (официальный справочник) — https://docs.swift.org/swift-book
- Swift API Design Guidelines — https://swift.org/documentation/api-design-guidelines/
- Swift 6 Migration Guide: Enable Data-Race Safety — https://www.swift.org/migration/documentation/swift-6-migration-guide/
- Swift Package Manager: Introducing Packages — https://www.swift.org/documentation/package-manager/
- Swift on Linux: Docker — https://github.com/apple/swift-docker

## Версии компилятора
- Swift 6.4 Released — https://www.swift.org/blog/swift-6.4-released/
- Swift 6.4.1 release announcement — https://www.swift.org/blog/swift-6.4.1-released/

## Презентация 1: Основы Swift
- Раздел «The Basics» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/thebasics/
- Раздел «Control Flow» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/controlflow/
- Раздел «Functions» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/functions/

## Презентация 2: Организация программ
- Раздел «Enumerations» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/enumerations/
- Раздел «Structures and Classes» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/classesandstructures/
- Раздел «Protocols» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/protocols/
- Раздел «Generics» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/generics/
- Раздел «Error Handling» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/errorhandling/

## Презентация 3: Продвинутый Swift
- Раздел «Automatic Reference Counting» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/automaticreferencecounting/
- Раздел «Memory Safety» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/memorysafety/
- Раздел «Concurrency» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/concurrency/
- Раздел «Actors» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/actors/
- Раздел «Noncopyable Structures and Enumerations» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/noncopyablestructures/
- Раздел «Property Wrappers» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/properties/#Property-Wrappers
- Раздел «Result Builders» справочника Swift — https://docs.swift.org/swift-book/documentation/the-swift-programming-language/resultbuilders/

## Пакет StudyDemo (слайды 2.19–2.20)

Пакет демонстрирует разделение программы на библиотечный модуль `DemoCore` и исполняемый модуль `DemoCLI`.

Расположение в репозитории: `02-swift/02/package_demo/`

Команда запуска из корня `02-swift`:
```bash
swift run --package-path 02/package_demo DemoCLI
```
