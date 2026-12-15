// Слабые ссылки и разрыв циклов владения
// Команда: swift -swift-version 6 src/weak_references.swift

final class Node {
    let name: String
    var partner: Node?
    weak var weakPartner: Node?
    init(_ name: String) { self.name = name }
    deinit { print("deinit: \(name)") }
}

func run() {
    let a = Node("A")
    let b = Node("B")
    a.weakPartner = b
    b.partner = a
    print("связи установлены")
}

run()
print("конец")
