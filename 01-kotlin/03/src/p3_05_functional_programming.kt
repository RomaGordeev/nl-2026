// Слайд 6: Функционально-ориентированное программирование (ФП)

fun applyOp(x: Int, y: Int, op: (Int, Int) -> Int): Int = op(x, y)

fun main() {
    val product = applyOp(6, 7) { a, b -> a * b }
    println("Произведение: $product") // 42

    // List — read-only интерфейс; filter/map создают новые списки, не меняя исходный
    val salaries = listOf(45_000, 120_000, 90_000)
    val bonusFund = salaries
        .filter { it >= 80_000 }
        .map { (it * 0.15).toInt() }
        .fold(0) { acc, b -> acc + b }

    println("Бонусный фонд: $bonusFund") // 31500
}
