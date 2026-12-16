// Конкурентность vs параллелизм
// Команда: swiftc -swift-version 6 -parse-as-library src/parallelism.swift -o .build/parallelism && ./.build/parallelism

@main
struct Demo {
    static func main() async {
        await withTaskGroup(of: Int.self) { group in
            for i in 1...4 {
                group.addTask {
                    try? await Task.sleep(for: .milliseconds(5))
                    return i
                }
            }
            var collected: [Int] = []
            for await value in group {
                collected.append(value)
            }
            print("получено элементов: \(collected.count)")
        }
    }
}
