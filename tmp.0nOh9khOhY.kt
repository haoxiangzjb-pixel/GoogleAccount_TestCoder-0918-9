fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.length > 3 }
}

fun main() {
    val strings = listOf("a", "hello", "world", "hi", "Kotlin", "code")
    val filtered = filterStrings(strings)
    println("Filtered strings: $filtered")
}
