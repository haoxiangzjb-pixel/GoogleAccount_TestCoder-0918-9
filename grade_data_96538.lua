-- 学生成绩数据
local studentData = {
    students = {
        {
            id = '001',
            name = '张三',
            grades = {
                {subject = '数学', score = 85},
                {subject = '语文', score = 78},
                {subject = '英语', score = 92},
            },
            average = 85.00
        },
        {
            id = '002',
            name = '李四',
            grades = {
                {subject = '数学', score = 90},
                {subject = '语文', score = 88},
                {subject = '英语', score = 85},
            },
            average = 87.67
        },
        {
            id = '003',
            name = '王五',
            grades = {
                {subject = '数学', score = 78},
                {subject = '语文', score = 82},
                {subject = '英语', score = 80},
            },
            average = 80.00
        },
        {
            id = '004',
            name = '赵六',
            grades = {
                {subject = '数学', score = 95},
                {subject = '语文', score = 89},
                {subject = '英语', score = 93},
            },
            average = 92.33
        },
        {
            id = '005',
            name = '孙七',
            grades = {
                {subject = '数学', score = 87},
                {subject = '语文', score = 85},
                {subject = '英语', score = 88},
            },
            average = 86.67
        },
    },
    classStats = {
        totalStudents = 5,
        classAverage = 86.33
    }
}

return studentData
