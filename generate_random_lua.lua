-- 生成随机命名的Lua文件并保存学生成绩和平均分

math.randomseed(os.time()) -- 设置随机种子

-- 生成随机文件名的函数
function generateRandomFileName()
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local name = "student_data_"
    for i = 1, 8 do
        local index = math.random(1, #chars)
        name = name .. chars:sub(index, index)
    end
    return name .. ".lua"
end

-- 学生成绩表
local studentGrades = {
    {name = "张三", score = 85},
    {name = "李四", score = 92},
    {name = "王五", score = 78},
    {name = "赵六", score = 88},
    {name = "钱七", score = 95}
}

-- 计算平均分函数
function calculateAverage(grades)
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

-- 计算平均分
local average = calculateAverage(studentGrades)

-- 生成随机文件名
local randomFileName = generateRandomFileName()

-- 创建并写入随机命名的Lua文件
local file = io.open(randomFileName, "w")
if file then
    file:write("-- 学生成绩数据 (随机生成文件)\n")
    file:write("local studentData = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(studentGrades) do
        file:write("        {name = \"" .. student.name .. "\", score = " .. student.score .. "},\n")
    end
    
    file:write("    },\n")
    file:write("    average = " .. string.format("%.2f", average) .. "\n")
    file:write("}\n\n")
    file:write("return studentData\n")
    
    file:close()
    
    print("学生成绩数据已保存到文件: " .. randomFileName)
    print("\n学生成绩:")
    for i, student in ipairs(studentGrades) do
        print(student.name .. ": " .. student.score)
    end
    print("\n平均分: " .. string.format("%.2f", average))
else
    print("无法创建文件: " .. randomFileName)
end