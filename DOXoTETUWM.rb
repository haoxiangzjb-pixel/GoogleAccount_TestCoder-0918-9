# Ruby script to iterate through an array using blocks and print elements

# Define an array of elements
array = [1, 2, 3, 4, 5, "hello", "world", 10, 20, "ruby"]

# Using each block to iterate through the array and print each element
puts "Iterating through array using block:"
array.each do |element|
  puts element
end

puts "\nUsing another approach with block:"
# Alternative way to use blocks with arrays
[10, 20, 30, 40, 50].each { |num| puts "Element: #{num}" }

puts "\nUsing select method with block:"
# Using a block with select method
selected = array.select { |item| item.is_a?(Integer) && item > 5 }
puts "Selected integers greater than 5: #{selected}"