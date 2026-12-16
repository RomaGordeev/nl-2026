// Демонстрация компиляции: SIL и LLVM
// Из каталога 02-swift/03 перед сборкой примеров с выводом в .build:
// Bash: mkdir -p .build
// PowerShell: New-Item -ItemType Directory -Force .build
// Команда: swift -swift-version 6 src/compilation.swift
// Дополнительно: swiftc -emit-sil src/compilation.swift

func square(_ x: Int) -> Int {
    x * x
}

let value = square(7)
print("квадрат: \(value)")
