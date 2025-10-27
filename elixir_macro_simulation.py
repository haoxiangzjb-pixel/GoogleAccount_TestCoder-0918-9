#!/usr/bin/env python3
"""
模拟Elixir宏的功能，打印编译时信息并保存到随机命名的.ex文件中
这展示了Elixir宏概念的实现方式
"""

import datetime
import random
import os


def simulate_elixir_macro(file_path=None, line_number=None, module_name=None):
    """
    模拟Elixir宏的功能
    """
    # 获取当前时间
    current_time = datetime.datetime.now()
    
    # 如果没有提供参数，则使用默认值
    if file_path is None:
        file_path = __file__
    if line_number is None:
        line_number = 1  # Python中难以准确获取调用行号，这里使用默认值
    if module_name is None:
        module_name = "ExampleModule"
    
    # 生成随机文件名
    timestamp = int(current_time.timestamp())
    random_part = random.randint(10000, 99999)
    random_filename = f"compile_info_{timestamp}_{random_part}.ex"
    
    # 创建包含编译信息的内容
    info_content = f"""# 编译信息文件
# 生成时间: {current_time}
# 源文件: {file_path}
# 行号: {line_number}
# 模块: {module_name}

# 这是一个自动生成的文件
# 模拟Elixir宏的功能
"""
    
    # 将信息保存到文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(info_content)
    
    # 打印编译时信息
    print("编译时信息:")
    print(f"  当前文件: {file_path}")
    print(f"  当前行号: {line_number}")
    print(f"  当前模块: {module_name}")
    print(f"  编译时间: {current_time}")
    print(f"  信息已保存到: {random_filename}")
    
    return f"编译信息已记录到 {random_filename}"


def example_usage():
    """
    模拟在Elixir模块中使用宏的示例
    """
    print("模拟Elixir宏的使用...")
    
    # 模拟调用宏来记录编译信息
    result = simulate_elixir_macro(
        file_path="example_module.ex",
        line_number=10,
        module_name="ExampleModule"
    )
    
    print(f"宏返回值: {result}")
    
    # 模拟另一个模块使用宏
    print("\n" + "="*50)
    print("另一个模块使用宏:")
    result2 = simulate_elixir_macro(
        file_path="another_module.ex",
        line_number=5,
        module_name="AnotherModule"
    )
    
    print(f"宏返回值: {result2}")


if __name__ == "__main__":
    example_usage()
    
    # 显示生成的文件
    print("\n" + "="*50)
    print("当前目录中的随机命名.ex文件:")
    generated_files = [f for f in os.listdir('.') if f.startswith('compile_info_') and f.endswith('.ex')]
    for f in generated_files:
        print(f"  - {f}")