import random
import string
from dataclasses import dataclass
from pathlib import Path

# 使用dataclass模拟Scala样例类的功能
@dataclass
class Point:
    x: float
    y: float
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()

def generate_random_filename(extension="txt", length=8):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(length))
    return f"point_{random_part}.{extension}"

def save_point_to_random_file(point):
    """将坐标点保存到随机命名的文件中"""
    filename = generate_random_filename()
    filepath = Path(filename)
    
    with open(filepath, 'w') as file:
        file.write(str(point))
    
    return filename

# 创建一个Point实例
point = Point(3.5, 7.2)
print(f"创建的坐标点: {point}")

# 保存到随机命名的文件
filename = save_point_to_random_file(point)
print(f"坐标点已保存到文件: {filename}")

# 验证文件内容
with open(filename, 'r') as file:
    content = file.read()
    print(f"文件内容: {content}")