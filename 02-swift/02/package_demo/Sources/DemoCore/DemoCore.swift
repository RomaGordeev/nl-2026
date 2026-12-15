public struct StudyTask {
    public let title: String
    public var isDone: Bool

    public init(title: String) {
        self.title = title
        self.isDone = false
    }

    public mutating func finish() { isDone = true }
}

public func summary(_ tasks: [StudyTask]) -> String {
    let done = tasks.filter { $0.isDone }.count
    return "Выполнено \(done) из \(tasks.count)"
}
