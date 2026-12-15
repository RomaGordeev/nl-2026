// Списки захвата замыканий: [weak self]
// Команда: swift -swift-version 6 src/closure_captures.swift

final class Loader {
    let name: String
    var onComplete: (() -> Void)?
    init(_ name: String) { self.name = name }
    func start() {
        onComplete = { [weak self] in
            guard let self else { return }
            print("завершено: \(name)")
        }
    }
    deinit { print("deinit: \(name)") }
}

func run() {
    let loader = Loader("задача")
    loader.start()
    if let completion = loader.onComplete {
        completion()
    }
}

run()
