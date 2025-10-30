-- 学生成绩表
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "孙七", score = 95}
}

-- 计算平均分
local totalScore = 0
local studentCount = #studentGrades

for i, student in ipairs(studentGrades) do
    totalScore = totalScore + student.score
end

local averageScore = totalScore / studentCount

-- 打印结果
print("学生成绩表:")
for i, student in ipairs(studentGrades) do
    print("  " .. student.name .. ": " .. student.score)
end

print("\n总分: " .. totalScore)
print("学生人数: " .. studentCount)
print("平均分: " .. string.format("%.2f", averageScore))

-- 将结果保存到表中
local result = {
    students = studentGrades,
    totalScore = totalScore,
    studentCount = studentCount,
    averageScore = averageScore
}

-- 返回结果表
return result