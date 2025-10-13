# ArrayOperations.jl
# This script demonstrates basic array operations in Julia.

# Create a sample array
arr = [10, 20, 30, 40, 50]

# Calculate the sum of the array
arr_sum = sum(arr)
println("The sum of the array is: ", arr_sum)

# Calculate the mean of the array
arr_mean = mean(arr)
println("The mean of the array is: ", arr_mean)

# Perform operations on a 2D array
matrix = [1 2; 3 4; 5 6]
println("\nThe original 2D array (matrix) is:")
println(matrix)

# Sum all elements in the 2D array
matrix_sum = sum(matrix)
println("The sum of all elements in the matrix is: ", matrix_sum)

# Calculate the mean across all elements in the 2D array
matrix_mean = mean(matrix)
println("The mean of all elements in the matrix is: ", matrix_mean)

# Calculate the sum along each column (dimension 1)
col_sums = sum(matrix, dims=1)
println("The sum along each column is: ", col_sums)

# Calculate the sum along each row (dimension 2)
row_sums = sum(matrix, dims=2)
println("The sum along each row is: ", row_sums)
