-- 生成随机命名的Lua文件来存储学生成绩和平均分
math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名
local randomName = "grades_" .. math.random(10000, 99999) .. ".lua"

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

-- 创建文件并写入数据
local file = io.open(randomName, "w")
if file then
    file:write("-- 学生成绩表和平均分\n")
    file:write("local studentData = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write(string.format('        {name = "%s", score = %d},\n', student.name, student.score))
    end
    
    file:write("    },\n")
    file:write(string.format("    totalScore = %d,\n", totalScore))
    file:write(string.format("    studentCount = %d,\n", studentCount))
    file:write(string.format("    averageScore = %.2f\n", averageScore))
    file:write("}\n\n")
    file:write("return studentData\n")
    
    file:close()
    print("学生成绩已保存到文件: " .. randomName)
    print("总分: " .. totalScore)
    print("学生人数: " .. studentCount)
    print("平均分: " .. string.format("%.2f", averageScore))
else
    print("无法创建文件: " .. randomName)
end