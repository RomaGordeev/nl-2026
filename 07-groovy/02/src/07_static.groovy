// Слайд 8. Статическая проверка типов
// Ожидаемый вывод:
//   5

import groovy.transform.CompileStatic

@CompileStatic
class Calc {
    int add(int a, int b) { a + b }

    // Ошибка компиляции: вызов находится внутри @CompileStatic-кода.
    // int invalid() {
    //     add("2", 3)
    // }
}

println new Calc().add(2, 3)
