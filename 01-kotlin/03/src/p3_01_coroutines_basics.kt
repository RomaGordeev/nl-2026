// Слайд 2: Конкурентность — suspend-функции и корутины (kotlinx.coroutines)
// Запуск (CLI):
//   kotlinc src/p3_01_coroutines_basics.kt -cp libs/kotlinx-coroutines-core-jvm-1.11.0.jar -include-runtime -d p3_01.jar
//   java -cp "p3_01.jar:libs/kotlinx-coroutines-core-jvm-1.11.0.jar" P3_01_coroutines_basicsKt
import kotlinx.coroutines.*

suspend fun fetchProfile(id: Int): String {
    delay(100) // Приостановка без блокировки потока ОС
    return "Профиль #$id"
}

fun main() = runBlocking {
    println("Старт: ${Thread.currentThread().name}")

    val job = launch {
        val profile = fetchProfile(42)
        println("Получено: $profile")
    }
    println("Основная корутина не заблокирована")
    job.join()
}
