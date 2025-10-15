// Groovy closure for filtering a list
// This closure filters elements based on a condition
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evenNumbers = filterClosure(numbers, { it % 2 == 0 })
println "Original list: ${numbers}"
println "Even numbers: ${evenNumbers}"

def strings = ["apple", "banana", "cherry", "date", "elderberry"]
def longStrings = filterClosure(strings, { it.length() > 5 })
println "Original strings: ${strings}"
println "Long strings (>5 chars): ${longStrings}"

// Alternative: a closure that returns another closure for reuse
def createFilter = { condition ->
    return { list -> list.findAll(condition) }
}

def greaterThan5Filter = createFilter { it > 5 }
def result = greaterThan5Filter([1, 3, 6, 8, 10, 2])
println "Numbers greater than 5: ${result}"