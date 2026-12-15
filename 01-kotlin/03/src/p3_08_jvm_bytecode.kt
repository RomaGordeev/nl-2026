// Слайд 9: Виртуальная машина (JVM) — Байт-код и inline value-классы

// В байт-коде хранится как примитив long, но боксится при использовании
// как nullable (UserId?), параметр дженерика (List<UserId>) или интерфейс/Any.
@JvmInline
value class UserId(val id: Long) {
    fun isValid(): Boolean = id > 0
}

class AppRuntime {
    companion object {
        @JvmStatic
        fun vmInfo(): String {
            val vmName = System.getProperty("java.vm.name")
            val vmVersion = System.getProperty("java.version")
            return "$vmName (JDK $vmVersion)"
        }
    }
}

fun main() {
    val uid = UserId(1024L)
    val boxed: Any = uid // Здесь происходит боксинг в объект-обёртку в куче
    println("UserId валиден: ${uid.isValid()} | boxed=$boxed")
    println("Среда исполнения: ${AppRuntime.vmInfo()}")
}
