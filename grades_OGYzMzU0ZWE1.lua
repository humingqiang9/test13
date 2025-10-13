-- Lua script to store student grades and calculate average

-- Define a table to store student data
local studentGrades = {
    { name = "Alice", grade = 95 },
    { name = "Bob", grade = 87 },
    { name = "Charlie", grade = 92 },
    { name = "Diana", grade = 88 },
    { name = "Eve", grade = 90 }
}

-- Calculate the average grade
local total = 0
for i, student in ipairs(studentGrades) do
    total = total + student.grade
end

local average = total / #studentGrades

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end
print("Average Grade: " .. average)

-- Return the table and average for potential further use
return {
    grades = studentGrades,
    average = average
}