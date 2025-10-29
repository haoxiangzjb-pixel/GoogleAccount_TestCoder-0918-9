// Замыкание для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования замыкания
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println "Четные числа: ${evenNumbers}"

def words = ["apple", "banana", "cherry", "avocado", "blueberry"]
def wordsStartingWithA = filterClosure(words) { it.startsWith("a") }
println "Слова, начинающиеся с 'a': ${wordsStartingWithA}"

// Ещё один пример - фильтрация строк по длине
def longWords = filterClosure(words) { it.length() > 5 }
println "Слова длиной больше 5 символов: ${longWords}"