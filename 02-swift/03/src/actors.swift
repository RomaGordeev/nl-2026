// actor: изоляция изменяемого состояния
// Команда: swiftc -swift-version 6 -parse-as-library src/actors.swift -o .build/actors && ./.build/actors

actor Counter {
    private var value = 0
    func increment() { value += 1 }
    func get() -> Int { value }
}

@main
struct Demo {
    static func main() async {
        let counter = Counter()
        await counter.increment()
        await counter.increment()
        let result = await counter.get()
        print("счётчик: \(result)")
    }
}
