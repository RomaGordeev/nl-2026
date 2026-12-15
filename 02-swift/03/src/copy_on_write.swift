// Copy-on-Write: общий буфер до первой мутации
// Команда: swift -swift-version 6 src/copy_on_write.swift

func address(of array: [Int]) -> Int {
    array.withUnsafeBufferPointer { pointer in
        Int(bitPattern: pointer.baseAddress)
    }
}

var first = [1, 2, 3]
var second = first
print("до мутации:")
print("  first:  \(address(of: first))")
print("  second: \(address(of: second))")

second.append(4)
print("после мутации:")
print("  first:  \(address(of: first))")
print("  second: \(address(of: second))")
