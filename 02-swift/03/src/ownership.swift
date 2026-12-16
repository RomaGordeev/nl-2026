// Передача владения: borrowing и consuming
// Команда: swift -swift-version 6 src/ownership.swift

struct Token {
    let id: Int
}

func inspect(_ t: borrowing Token) {
    print("читаю: \(t.id)")
}

func take(_ t: consuming Token) {
    print("забираю: \(t.id)")
}

let token = Token(id: 1)
inspect(token)   // borrowing: token остаётся владельцем
take(token)      // take получает собственное значение
inspect(token)   // Token копируемый, поэтому token по-прежнему доступен
