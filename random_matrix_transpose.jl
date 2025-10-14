# 创建一个 3x3 的随机整数矩阵
A = rand(1:10, 3, 3)

println("原始矩阵 A:")
display(A)

# 计算矩阵 A 的转置
A_transpose = A'

println("\n转置矩阵 A':")
display(A_transpose)