#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "使用each块遍历数组:"
array.each do |element|
  puts element
end

puts "\n使用each_with_index块遍历数组，同时获取索引和值:"
array.each_with_index do |element, index|
  puts "索引: #{index}, 元素: #{element}"
end

puts "\n使用map块转换数组元素:"
squared = [1, 2, 3, 4, 5].map { |x| x ** 2 }
puts "原数组的平方: #{squared}"

puts "\n使用select块筛选数组元素:"
even_numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10].select { |x| x.even? }
puts "偶数: #{even_numbers}"