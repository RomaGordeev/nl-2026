// Слайд 11: Сборщик мусора (Garbage Collector) и слабые ссылки (WeakReference)
import java.lang.ref.WeakReference

class CacheItem(val name: String)

fun main() {
    var strongRef: CacheItem? = CacheItem("Временный буфер")
    val weakRef = WeakReference(strongRef)

    println("До очистки: объект в кэше = ${weakRef.get()?.name}")

    // Обнуляем сильную ссылку — объект становится кандидатом на удаление GC
    strongRef = null
    // System.gc() — лишь подсказка JVM, а не гарантия немедленной сборки мусора
    System.gc()

    println("После System.gc(): в кэше = ${weakRef.get()?.name ?: "очищено GC"}")
}
