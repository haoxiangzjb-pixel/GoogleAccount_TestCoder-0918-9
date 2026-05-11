-- 学生成绩表
local students = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分
local function calculate_average(students)
    local total = 0
    for _, student in ipairs(students) do
        total = total + student.score
    end
    return total / #students
end

-- 生成随机文件名
math.randomseed(os.time())
local random_name = "grades_" .. math.random(10000, 99999) .. ".lua"

-- 计算平均分
local average = calculate_average(students)

-- 输出结果
print("学生成绩列表:")
for _, student in ipairs(students) do
    print(string.format("  %s: %d分", student.name, student.score))
end
print(string.format("\n平均分: %.2f", average))

-- 保存数据到随机命名的文件
local content = [[
-- 学生成绩数据
local students = {
]]

for i, student in ipairs(students) do
    content = content .. string.format('    {name = "%s", score = %d}', student.name, student.score)
    if i < #students then
        content = content .. ","
    end
    content = content .. "\n"
end

content = content .. [[
}

-- 平均分
local average = ]] .. string.format("%.2f", average) .. [[

return {students = students, average = average}
]]

-- 写入文件
local file = io.open(random_name, "w")
if file then
    file:write(content)
    file:close()
    print(string.format("\n数据已保存到文件: %s", random_name))
else
    print("错误：无法创建文件")
end
