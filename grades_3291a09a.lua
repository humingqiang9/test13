-- Lua script to store student grades and calculate average

-- Define a table to store student data
local studentGrades = {
    { name = "Alice", grade = 85 },
    { name = "Bob", grade = 92 },
    { name = "Charlie", grade = 78 },
    { name = "Diana", grade = 96 },
    { name = "Eve", grade = 88 }
}

-- Function to calculate the average grade
local function calculateAverage(grades)
    local sum = 0
    for i, student in ipairs(grades) do
        sum = sum + student.grade
    end
    return sum / #grades
end

-- Calculate the average
local averageGrade = calculateAverage(studentGrades)

-- Print the results
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print(i .. ". " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. averageGrade)

-- Return the table and average for potential further use if loaded as a module
return {
    grades = studentGrades,
    average = averageGrade
}