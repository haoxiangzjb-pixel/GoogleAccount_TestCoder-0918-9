#!/usr/bin/env ruby

# Define an array of elements
array = ["apple", "banana", "cherry", "date", "elderberry", "fig", "grape"]

# Use a block to iterate through the array and print each element
puts "Iterating through array using a block:"
array.each do |element|
  puts element
end

puts "\nUsing another approach with a block:"
# Another example with numbers
numbers = [1, 2, 3, 4, 5]
numbers.each { |num| puts "Number: #{num}" }