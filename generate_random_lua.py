import random
import string
import os

def generate_random_filename(ext=".lua"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(8))
    return f"random_{random_part}{ext}"

# 读取原始Lua文件内容
with open('/workspace/student_grades.lua', 'r', encoding='utf-8') as f:
    lua_content = f.read()

# 生成随机文件名
random_filename = generate_random_filename()

# 将内容写入随机命名的文件
with open(f'/workspace/{random_filename}', 'w', encoding='utf-8') as f:
    f.write(lua_content)

print(f"学生成绩Lua代码已保存到随机命名的文件: {random_filename}")