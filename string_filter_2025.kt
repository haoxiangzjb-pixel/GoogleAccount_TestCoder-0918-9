/**
 * Функция для фильтрации списка строк по заданному критерию
 * @param strings Список строк для фильтрации
 * @param predicate Функция-предикат для определения, какие строки оставить
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Пример использования функции
fun main() {
    val sampleStrings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Фильтруем строки, оставляя только те, что длиннее 5 символов
    val filtered = filterStrings(sampleStrings) { it.length > 5 }
    println("Строки длиннее 5 символов: $filtered")
    
    // Фильтруем строки, начинающиеся с буквы 'a'
    val startsWithA = filterStrings(sampleStrings) { it.startsWith('a') }
    println("Строки, начинающиеся с 'a': $startsWithA")
    
    // Фильтруем строки, содержащие букву 'e'
    val containsE = filterStrings(sampleStrings) { it.contains('e') }
    println("Строки, содержащие 'e': $containsE")
}