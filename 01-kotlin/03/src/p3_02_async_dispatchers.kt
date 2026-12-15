// Слайд 3: Параллельные вычисления (async/await), диспетчеры и синхронизация
// Запуск (CLI):
//   kotlinc src/p3_02_async_dispatchers.kt -cp libs/kotlinx-coroutines-core-jvm-1.11.0.jar -include-runtime -d p3_02.jar
//   java -cp "p3_02.jar:libs/kotlinx-coroutines-core-jvm-1.11.0.jar" P3_02_async_dispatchersKt
import kotlinx.coroutines.*
import java.util.concurrent.atomic.AtomicInteger

fun main() = runBlocking {
    val counter = AtomicInteger(0)

    val taskA = async(Dispatchers.Default) {
        delay(50)
        counter.incrementAndGet()
        120
    }
    val taskB = async(Dispatchers.Default) {
        delay(50)
        counter.incrementAndGet()
        80
    }

    val total = taskA.await() + taskB.await()
    println("Сумма: $total")
    println("Выполнено задач: ${counter.get()}")
}
