// Слайд 11: Коллекции — Массивы, списки (List), множества (Set) и карты (Map)

fun main() {
    // 1. Примитивный массив без накладных расходов боксинга
    val primes: IntArray = intArrayOf(2, 3, 5, 7, 11)
    println("Первый элемент: ${primes[0]}, всего: ${primes.size}")

    // 2. List — интерфейс только для чтения (read-only), а не гарантия неизменяемости
    // или потокобезопасности: за ссылкой List может стоять MutableList.
    val mutableTasks: MutableList<String> = mutableListOf("Код", "Тесты")
    val readOnlyView: List<String> = mutableTasks
    mutableTasks.add("Релиз") // Изменение видно и через readOnlyView

    // 3. Множество (Set) — хранит только уникальные элементы
    val uniqueTags: Set<String> = setOf("kotlin", "jvm", "kotlin", "coroutines")

    // 4. Ассоциативный словарь / карта (Map)
    val versions: Map<String, String> = mapOf(
        "Kotlin" to "2.5.0",
        "Java" to "21 LTS"
    )

    println("Задачи (read-only view): $readOnlyView")
    println("Уникальные теги: $uniqueTags")
    println("Версия Kotlin: ${versions["Kotlin"]}")
}
