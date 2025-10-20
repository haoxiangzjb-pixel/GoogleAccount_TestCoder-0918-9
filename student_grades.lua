-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate and print the average
local average = calculateAverage(studentGrades)
print("Student Grades:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Function to generate random filename
math.randomseed(os.time())
local randomName = "grades_output_" .. math.random(10000, 99999) .. ".lua"

-- Prepare data to save
local outputData = {
    grades = studentGrades,
    average = average
}

-- Save the data to the randomly named file
local file = io.open(randomName, "w")
if file then
    file:write("-- Student grades and average calculated on " .. os.date() .. "\n")
    file:write("return {\n")
    file:write("  grades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("  },\n")
    file:write("  average = " .. string.format("%.2f", average) .. "\n")
    file:write("}\n")
    file:close()
    print("\nData saved to: " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end