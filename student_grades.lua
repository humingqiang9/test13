-- Lua script to store student grades and calculate average

-- Create a table to store student data
local students = {
    { name = "Alice", grade = 85 },
    { name = "Bob", grade = 92 },
    { name = "Charlie", grade = 78 },
    { name = "Diana", grade = 96 },
    { name = "Eve", grade = 88 }
}

-- Function to calculate the average grade
local function calculate_average(grade_table)
    local sum = 0
    local count = 0
    for _, student in ipairs(grade_table) do
        sum = sum + student.grade
        count = count + 1
    end
    if count == 0 then
        return 0 -- Avoid division by zero
    end
    return sum / count
end

-- Calculate the average
local average_grade = calculate_average(students)

-- Print the results
print("Student Grades:")
for _, student in ipairs(students) do
    print("Name: " .. student.name .. ", Grade: " .. student.grade)
end
print("\nAverage Grade: " .. average_grade)

-- Return the table and average for potential further use if this script is required by another
return {
    students = students,
    average = average_grade
}