#!/usr/bin/env ruby

# Array of sample elements
arr = [1, 2, 3, 4, 5, "hello", "world", 3.14, true, false]

puts "Using each block to iterate through array:"
arr.each do |element|
  puts element
end

puts "\nUsing each block with different syntax:"
arr.each { |element| puts "Element: #{element}" }

puts "\nUsing select and each to filter and print only integers:"
arr.select { |element| element.is_a?(Integer) }.each { |element| puts element }

puts "\nUsing map (collect) with a block to transform elements:"
doubled_numbers = arr.select { |element| element.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nUsing index-based iteration with each_with_index:"
arr.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end