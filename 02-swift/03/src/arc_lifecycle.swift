// Время жизни объекта: ARC и deinit
// Команда: swift -swift-version 6 src/arc_lifecycle.swift

final class Resource {
    let name: String
    init(_ name: String) {
        self.name = name
        print("создан: \(name)")
    }
    deinit {
        print("освобождаю \(name)")
    }
}

func use() {
    let r = Resource("A")
    print("внутри: \(r.name)")
}

use()
print("после функции")
