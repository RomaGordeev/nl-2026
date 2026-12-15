// async let: параллельное выполнение нескольких задач
// Команда: swiftc -swift-version 6 -parse-as-library src/async_let.swift -o .build/async_let && ./.build/async_let

func loadA() async -> String { "A" }
func loadB() async -> String { "B" }

@main
struct Demo {
    static func main() async {
        async let first = loadA()
        async let second = loadB()
        let pair = await (first, second)
        print("результат: \(pair)")
    }
}
