# Ruby script to iterate through array using blocks
arr = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Using each block to iterate through array:'
arr.each do |element|
  puts element
end

puts '\nUsing each_with_index block:'
arr.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts '\nUsing block with select to filter elements:'
long_elements = arr.select { |element| element.length > 5 }
puts 'Elements with length > 5:'
long_elements.each { |element| puts element }
