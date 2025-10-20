fun filterStrings(inputList: List<String>, filterCriteria: (String) -> Boolean): List<String> {
    return inputList.filter(filterCriteria)
}

// Пример использования
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    val filtered = filterStrings(strings) { it.length > 5 }
    println(filtered) // Выведет: [banana, cherry, elderberry]
}