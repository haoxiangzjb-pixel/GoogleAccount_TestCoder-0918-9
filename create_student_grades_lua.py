import random
import os

# 学生成绩数据
student_grades = [
    {"name": "张三", "score": 85},
    {"name": "李四", "score": 92},
    {"name": "王五", "score": 78},
    {"name": "赵六", "score": 88},
    {"name": "孙七", "score": 95}
]

# 计算平均分
total_score = sum(student["score"] for student in student_grades)
student_count = len(student_grades)
average_score = total_score / student_count

# 生成随机文件名
random_filename = f"grades_{random.randint(10000, 99999)}.lua"

# 创建Lua格式的文件内容
lua_content = f"""-- 学生成绩表和平均分
local studentData = {{
    students = {{\n"""

for student in student_grades:
    lua_content += f'        {{name = "{student["name"]}", score = {student["score"]}}},\n'

lua_content += f"""    }},
    totalScore = {total_score},
    studentCount = {student_count},
    averageScore = {average_score:.2f}
}}

return studentData
"""

# 写入文件
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"学生成绩已保存到文件: {random_filename}")
print(f"总分: {total_score}")
print(f"学生人数: {student_count}")
print(f"平均分: {average_score:.2f}")

# 显示文件内容
print("\n生成的Lua文件内容:")
print(lua_content)