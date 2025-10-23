# Ruby script to demonstrate iterating through an array using blocks and printing elements

# Define an array
arr = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Method 1: Using each block to iterate and print elements
puts "Using each block:"
arr.each do |element|
  puts element
end

puts "\nUsing each with a single-line block:"
arr.each { |element| puts element }

# Method 2: Using each_with_index to get both index and element
puts "\nUsing each_with_index block:"
arr.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

# Method 3: Using map to transform elements (just for demonstration)
puts "\nUsing map block to transform elements:"
doubled = arr.select { |x| x.is_a?(Numeric) }.map { |x| x * 2 }
puts "Doubled numeric values: #{doubled}"

# Method 4: Using select to filter elements
puts "\nUsing select block to filter numeric values:"
numeric_values = arr.select { |element| element.is_a?(Numeric) }
puts "Numeric values: #{numeric_values}"

# Method 5: Using collect (alias for map) to transform
puts "\nUsing collect block to convert all to strings:"
string_values = arr.collect { |element| element.to_s }
puts "String values: #{string_values}"