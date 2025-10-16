#!/usr/bin/env ruby

# Define an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Using each block to iterate through the array and print elements
puts "Using each block to iterate:"
array.each do |element|
  puts element
end

puts "\nUsing map block to iterate and transform:"
# Using map block to iterate and transform elements
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num ** 2 }
puts "Squared numbers: #{squared_numbers}"

puts "\nUsing select block to filter elements:"
# Using select block to filter only string elements
string_elements = array.select { |item| item.is_a?(String) }
puts "String elements: #{string_elements}"