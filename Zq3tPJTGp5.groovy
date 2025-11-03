// Замыкание для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def filteredNumbers = filterClosure(numbers) { it > 5 }

println "Исходный список: ${numbers}"
println "Отфильтрованный список (числа > 5): ${filteredNumbers}"

// Еще один пример с фильтрацией строк
def strings = ["hello", "world", "groovy", "closure", "filter"]
def filteredStrings = filterClosure(strings) { it.length() > 5 }

println "Исходный список строк: ${strings}"
println "Отфильтрованный список строк (длина > 5): ${filteredStrings}"