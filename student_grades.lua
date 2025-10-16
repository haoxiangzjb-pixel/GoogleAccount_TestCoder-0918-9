-- Lua表存储学生成绩并计算平均分

-- 学生成绩表
local studentGrades = {
    {name = "张三", grade = 85},
    {name = "李四", grade = 92},
    {name = "王五", grade = 78},
    {name = "赵六", grade = 88},
    {name = "钱七", grade = 95}
}

-- 计算平均分
local total = 0
local count = #studentGrades
for i, student in ipairs(studentGrades) do
    total = total + student.grade
end

local average = total / count

-- 输出结果
print("学生成绩列表:")
for i, student in ipairs(studentGrades) do
    print(i .. ". " .. student.name .. ": " .. student.grade .. "分")
end

print("\n总分: " .. total)
print("学生人数: " .. count)
print("平均分: " .. string.format("%.2f", average) .. "分")

-- 返回结果表
return {
    students = studentGrades,
    total = total,
    count = count,
    average = average
}