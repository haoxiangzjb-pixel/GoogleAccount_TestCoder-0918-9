fun filterStrings(inputList: List<String>, minLength: Int = 3): List<String> {
    return inputList.filter { it.length > minLength }
}

// Пример использования
fun main() {
    val strings = listOf("hello", "hi", "kotlin", "code", "a", "filter")
    val filtered = filterStrings(strings)
    println("Оригинальный список: $strings")
    println("Отфильтрованный список (длина > 3): $filtered")
}