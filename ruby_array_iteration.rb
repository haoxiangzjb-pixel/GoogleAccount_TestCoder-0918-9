#!/usr/bin/env ruby

# 创建一个示例数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 3.14, true, false]

puts "使用Ruby块遍历数组并打印元素："

# 使用each块遍历数组并打印每个元素
array.each do |element|
  puts element
end

puts "\n使用each_with_index块遍历数组并打印每个元素及其索引："

# 使用each_with_index块遍历数组并打印每个元素及其索引
array.each_with_index do |element, index|
  puts "索引: #{index}, 元素: #{element}"
end

puts "\n使用块遍历数组并打印元素（另一种方式）："

# 使用块的另一种形式
array.each { |element| puts "元素: #{element}" }