// Некопируемые типы: ~Copyable и перенос владения
// Команда: swift -swift-version 6 src/noncopyable.swift

struct FileHandle: ~Copyable {
    let id: Int
    deinit { print("закрываю дескриптор \(id)") }
    consuming func close() { print("close \(id)") }
}

func release(_ h: consuming FileHandle) {
    h.close()
}

func demo() {
    let handle = FileHandle(id: 7)
    release(handle)        // владение передано, handle больше недоступен
    // release(handle)     // ошибка: значение уже потреблено
}

demo()
