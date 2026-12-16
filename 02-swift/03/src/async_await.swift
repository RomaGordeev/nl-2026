// async/await: приостановка без блокировки потока
// Команда: swiftc -swift-version 6 -parse-as-library src/async_await.swift -o .build/async_await && ./.build/async_await

func loadTitle() async -> String {
    "Swift"
}

@main
struct Demo {
    static func main() async {
        let title = await loadTitle()
        print("загружено: \(title)")
    }
}
