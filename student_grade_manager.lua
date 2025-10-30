-- 学生成绩管理系统
local StudentGradeManager = {}

-- 学生数据表
StudentGradeManager.students = {}

-- 添加学生
function StudentGradeManager:addStudent(name, studentId)
    local student = {
        id = studentId,
        name = name,
        grades = {}
    }
    table.insert(self.students, student)
    print("已添加学生: " .. name .. " (ID: " .. studentId .. ")")
end

-- 录入成绩
function StudentGradeManager:addGrade(studentId, subject, score)
    for i, student in ipairs(self.students) do
        if student.id == studentId then
            table.insert(student.grades, {subject = subject, score = score})
            print("已为 " .. student.name .. " 录入 " .. subject .. " 成绩: " .. score)
            return
        end
    end
    print("未找到ID为 " .. studentId .. " 的学生")
end

-- 获取学生信息
function StudentGradeManager:getStudent(studentId)
    for i, student in ipairs(self.students) do
        if student.id == studentId then
            return student
        end
    end
    return nil
end

-- 计算学生平均分
function StudentGradeManager:calculateAverage(studentId)
    local student = self:getStudent(studentId)
    if not student then
        print("未找到ID为 " .. studentId .. " 的学生")
        return nil
    end
    
    if #student.grades == 0 then
        print(student.name .. " 暂无成绩记录")
        return 0
    end
    
    local total = 0
    for i, grade in ipairs(student.grades) do
        total = total + grade.score
    end
    
    return total / #student.grades
end

-- 计算全班平均分
function StudentGradeManager:classAverage(subject)
    local total = 0
    local count = 0
    
    for i, student in ipairs(self.students) do
        for j, grade in ipairs(student.grades) do
            if subject == nil or grade.subject == subject then
                total = total + grade.score
                count = count + 1
            end
        end
    end
    
    if count == 0 then
        print("没有找到科目为 " .. (subject or "全部") .. " 的成绩记录")
        return 0
    end
    
    return total / count
end

-- 显示学生成绩单
function StudentGradeManager:printTranscript(studentId)
    local student = self:getStudent(studentId)
    if not student then
        print("未找到ID为 " .. studentId .. " 的学生")
        return
    end
    
    print("\n========== " .. student.name .. " 的成绩单 ==========")
    print("学号: " .. student.id)
    
    if #student.grades == 0 then
        print("暂无成绩记录")
        print("==========================================\n")
        return
    end
    
    for i, grade in ipairs(student.grades) do
        print(grade.subject .. ": " .. grade.score .. "分")
    end
    
    local avg = self:calculateAverage(studentId)
    print("平均分: " .. string.format("%.2f", avg) .. "分")
    print("==========================================\n")
end

-- 显示全班成绩统计
function StudentGradeManager:printClassReport()
    print("\n========== 全班成绩统计 ==========")
    print("学生总数: " .. #self.students)
    
    for i, student in ipairs(self.students) do
        local avg = self:calculateAverage(student.id)
        print(student.name .. " (ID: " .. student.id .. ") 平均分: " .. string.format("%.2f", avg) .. "分")
    end
    
    local classAvg = self:classAverage()
    print("全班总平均分: " .. string.format("%.2f", classAvg) .. "分")
    print("================================\n")
end

-- 按平均分排序学生
function StudentGradeManager:rankStudents()
    -- 创建一个包含学生和平均分的临时表
    local ranked = {}
    for i, student in ipairs(self.students) do
        local avg = self:calculateAverage(student.id)
        table.insert(ranked, {name = student.name, id = student.id, average = avg})
    end
    
    -- 按平均分降序排序
    table.sort(ranked, function(a, b)
        return a.average > b.average
    end)
    
    print("\n========== 学生排名 ==========")
    for i, student in ipairs(ranked) do
        print(i .. ". " .. student.name .. " (ID: " .. student.id .. ") 平均分: " .. string.format("%.2f", student.average) .. "分")
    end
    print("============================\n")
end

-- 初始化一些示例数据
function StudentGradeManager:initSampleData()
    self:addStudent("张三", "001")
    self:addStudent("李四", "002")
    self:addStudent("王五", "003")
    self:addStudent("赵六", "004")
    self:addStudent("孙七", "005")
    
    -- 为学生录入成绩
    self:addGrade("001", "数学", 85)
    self:addGrade("001", "语文", 78)
    self:addGrade("001", "英语", 92)
    
    self:addGrade("002", "数学", 90)
    self:addGrade("002", "语文", 88)
    self:addGrade("002", "英语", 85)
    
    self:addGrade("003", "数学", 78)
    self:addGrade("003", "语文", 82)
    self:addGrade("003", "英语", 80)
    
    self:addGrade("004", "数学", 95)
    self:addGrade("004", "语文", 89)
    self:addGrade("004", "英语", 93)
    
    self:addGrade("005", "数学", 87)
    self:addGrade("005", "语文", 85)
    self:addGrade("005", "英语", 88)
end

-- 运行示例
print("学生成绩管理系统")
print("==================")

-- 初始化示例数据
StudentGradeManager:initSampleData()

-- 显示所有学生成绩单
for i, student in ipairs(StudentGradeManager.students) do
    StudentGradeManager:printTranscript(student.id)
end

-- 显示全班统计
StudentGradeManager:printClassReport()

-- 显示学生排名
StudentGradeManager:rankStudents()

return StudentGradeManager