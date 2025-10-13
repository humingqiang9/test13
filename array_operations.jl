# array_operations.jl
# This script demonstrates basic array operations in Julia.

# Define an example array
arr = [1, 2, 3, 4, 5]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of the array: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of the array: ", mean_result)

# Calculate the maximum value
max_result = maximum(arr)
println("Maximum value in the array: ", max_result)

# Calculate the minimum value
min_result = minimum(arr)
println("Minimum value in the array: ", min_result)

# Calculate the length of the array
length_result = length(arr)
println("Length of the array: ", length_result)