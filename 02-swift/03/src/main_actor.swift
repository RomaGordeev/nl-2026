// @MainActor: изоляция в главном потоке
// Команда: swiftc -swift-version 6 -parse-as-library src/main_actor.swift -o .build/main_actor && ./.build/main_actor

@MainActor
final class ViewModel {
    var title: String = "Курс"
    func update() { title = "Обновлено" }
}

@main
struct Demo {
    @MainActor
    static func main() async {
        let vm = ViewModel()
        vm.update()        // тот же изолятор — await не нужен
        print("заголовок: \(vm.title)")
    }
}
// Из неизолированного async-контекста тот же вызов требует await:
//   await vm.update()
