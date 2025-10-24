-- Lua script to store student grades in a table and calculate average
local student_grades = {
    {name = "Alice", score = 85},
    {name = "Bob", score = 92},
    {name = "Charlie", score = 78},
    {name = "Diana", score = 96},
    {name = "Eve", score = 88}
}

-- Function to calculate average grade
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.score
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate and print the average
local avg_score = calculate_average(student_grades)
print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.score)
end

print("\nAverage Score: " .. string.format("%.2f", avg_score))

-- Save the data to a new file with random name
local random_name = "student_data_" .. math.random(100000, 999999) .. ".lua"
local file = io.open(random_name, "w")

if file then
    file:write("-- Student grades data and average\n")
    file:write("local student_grades = {\n")
    for i, student in ipairs(student_grades) do
        file:write("    {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    file:write("}\n\n")
    file:write("-- Average score: " .. string.format("%.2f", avg_score) .. "\n")
    file:write("return {grades = student_grades, average = " .. string.format("%.2f", avg_score) .. "}\n")
    file:close()
    
    print("\nData saved to: " .. random_name)
else
    print("Error: Could not create file " .. random_name)
end