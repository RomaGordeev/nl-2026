// Слайд 12: Стандартная библиотека ввода-вывода — Консоль и файлы
import java.io.File

fun main() {
    // 1. Работа с консолью (безопасное чтение с подстановкой по умолчанию)
    print("Введите имя пользователя (или Enter для 'Гость'): ")
    val user = readlnOrNull()?.ifBlank { "Гость" } ?: "Гость"
    println("Привет, $user!")

    // 2. Уникальный временный файл — не перезаписывает и не удаляет чужие файлы
    val logFile = File.createTempFile("session_log_", ".txt")
    try {
        logFile.writeText("Сессия запущена: пользователь $user\n")
        logFile.appendText("Статус: успешно обработано\n")

        // 3. Построчное чтение с автоматическим закрытием ресурса (useLines)
        val lineCount = logFile.useLines { lines ->
            lines.onEach { line -> println("Прочитано: $line") }.count()
        }
        println("Прочитано строк: $lineCount")
    } finally {
        // Гарантированное удаление временного файла
        logFile.delete()
    }
}
