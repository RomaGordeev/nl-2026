// Группы задач: withTaskGroup
// Команда: swiftc -swift-version 6 -parse-as-library src/task_groups.swift -o .build/task_groups && ./.build/task_groups

@main
struct Demo {
    static func main() async {
        let total = await withTaskGroup(of: Int.self) { group in
            for i in 1...4 {
                group.addTask { i * i }
            }
            var sum = 0
            for await value in group {
                sum += value
            }
            return sum
        }
        print("сумма квадратов: \(total)")
    }
}
