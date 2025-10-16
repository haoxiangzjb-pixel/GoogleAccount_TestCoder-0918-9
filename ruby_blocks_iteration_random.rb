#!/usr/bin/env ruby

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using each block to iterate through the array:"
elements.each do |element|
  puts element
end

puts "\nUsing each_with_index block to iterate with index:"
elements.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized = elements.map do |element|
  element.capitalize
end
puts capitalized.join(', ')

puts "\nUsing select block to filter elements:"
long_names = elements.select do |element|
  element.length > 5
end
puts "Elements with more than 5 characters: #{long_names.join(', ')}"

puts "\nUsing collect block (alias for map):"
upcased = elements.collect do |element|
  element.upcase
end
puts upcased.join(', ')

puts "\nUsing reject block to exclude elements:"
short_names = elements.reject do |element|
  element.length > 5
end
puts "Elements with 5 or fewer characters: #{short_names.join(', ')}"