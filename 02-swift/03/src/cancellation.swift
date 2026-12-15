// Отмена задач: кооперативная проверка флага
// Команда: swiftc -swift-version 6 -parse-as-library src/cancellation.swift -o .build/cancellation && ./.build/cancellation

@main
struct Demo {
    static func main() async {
        let task = Task {
            for i in 1...5 {
                if Task.isCancelled {
                    print("отменено на \(i)")
                    break
                }
                print("шаг \(i)")
            }
        }
        task.cancel()
        _ = await task.value
    }
}
