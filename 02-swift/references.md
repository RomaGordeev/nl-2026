# Источники учебного курса Swift

## Общие источники
- [The Swift Programming Language (официальный справочник)](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/)
- [Swift API Design Guidelines](https://www.swift.org/documentation/api-design-guidelines/)
- [Swift 6 Migration Guide: Enable Data-Race Safety](https://www.swift.org/migration/documentation/swift-6-concurrency-migration-guide/enabledataracesafety/)
- [Swift Package Manager: Introducing Packages](https://docs.swift.org/latest/documentation/packagemanagerdocs/introducingpackages/)
- [Swift on Linux: Docker](https://www.swift.org/install/linux/docker/)

## Версии компилятора
- [Swift 6.4 Released](https://www.swift.org/blog/swift-6.4-released/)
- [Swift 6.4.1 release announcement](https://forums.swift.org/t/announcing-swift-6-4-1/90029)

## Презентация 1: Основы Swift
- Раздел «The Basics» справочника Swift
- Раздел «Control Flow» справочника Swift
- Раздел «Functions» справочника Swift

## Презентация 2: Организация программ
- Раздел «Enumerations» справочника Swift
- Раздел «Structures and Classes» справочника Swift
- Раздел «Protocols» справочника Swift
- Раздел «Generics» справочника Swift
- Раздел «Error Handling» справочника Swift

## Презентация 3: Продвинутый Swift
- Раздел «Automatic Reference Counting» справочника Swift
- Раздел «Memory Safety» справочника Swift
- Раздел «Concurrency» справочника Swift
- Раздел «Actors» справочника Swift
- Раздел «Noncopyable Structures and Enumerations» справочника Swift
- Раздел «Property Wrappers» справочника Swift
- Раздел «Result Builders» справочника Swift

## Пакет StudyDemo (слайды 2.19–2.20)

Пакет демонстрирует разделение программы на библиотечный модуль `DemoCore` и исполняемый модуль `DemoCLI`.

Расположение в репозитории: `src/package_demo/`

Команда запуска из корня `02-swift`:
```bash
swift run --package-path src/package_demo DemoCLI
