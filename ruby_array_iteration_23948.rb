#!/usr/bin/env ruby

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using a block:"
elements.each do |element|
  puts element
end

puts "\nUsing block with index:"
elements.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

# Another example with numbers
numbers = [1, 2, 3, 4, 5]
puts "\nIterating through numbers:"
numbers.each { |num| puts "Number: #{num}" }