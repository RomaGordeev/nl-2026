// Sendable: безопасная передача данных между задачами
// Команда: swiftc -swift-version 6 -parse-as-library src/sendable.swift -o .build/sendable && ./.build/sendable

struct Report: Sendable {
    let title: String
    let score: Int
}

@main
struct Demo {
    static func main() async {
        let report = Report(title: "Swift", score: 95)
        let copy = await Task.detached { report }.value
        print("получено: \(copy.title) — \(copy.score)")
    }
}
