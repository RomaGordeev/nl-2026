// Result builders: декларативные DSL
// Команда: swift -swift-version 6 src/result_builders.swift

@resultBuilder
struct Paragraphs {
    static func buildBlock(_ parts: String...) -> String {
        parts.map { "<p>\($0)</p>" }.joined()
    }
}

func render(@Paragraphs _ content: () -> String) -> String {
    content()
}

let html = render {
    "Первый абзац"
    "Второй абзац"
}
print(html)
