# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
println(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)
# 或者可以使用 matrix'

println("转置后的矩阵:")
println(transposed_matrix)

# 创建一个更复杂的例子
println("\n另一个例子:")
matrix2 = [1 2 3 4; 5 6 7 8]
println("原始矩阵2:")
println(matrix2)

transposed_matrix2 = matrix2'
println("转置后的矩阵2:")
println(transposed_matrix2)