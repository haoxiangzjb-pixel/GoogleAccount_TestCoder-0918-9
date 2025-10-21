#!/usr/bin/env ruby

# Ruby script demonstrating using blocks to iterate through an array and print elements

# Define an array of sample elements
sample_array = ["apple", "banana", "cherry", "date", "elderberry"]

puts "Using each block to iterate through array:"
sample_array.each do |element|
  puts element
end

puts "\nUsing each block with index:"
sample_array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

puts "\nUsing map block to transform elements:"
capitalized = sample_array.map { |element| element.capitalize }
capitalized.each { |element| puts element }

puts "\nUsing select block to filter elements:"
long_names = sample_array.select { |element| element.length > 5 }
puts "Elements with length > 5:"
long_names.each { |element| puts element }