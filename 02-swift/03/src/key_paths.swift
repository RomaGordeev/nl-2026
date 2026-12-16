// Key paths: типобезопасная адресация свойств
// Команда: swift -swift-version 6 src/key_paths.swift

struct Student {
    let name: String
    let score: Int
}

let group = [
    Student(name: "Анна", score: 85),
    Student(name: "Олег", score: 92),
    Student(name: "Мария", score: 78)
]

let names = group.map(\.name)
print("имена: \(names)")

let top = group.sorted { $0.score > $1.score }
print("лучший: \(top[0].name)")
