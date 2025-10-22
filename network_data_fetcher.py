import requests
import random
import string
import os

def fetch_and_save_network_data(url):
    """
    异步获取网络数据并保存到随机命名的.dart文件中
    """
    try:
        # 发起HTTP GET请求
        response = requests.get(url)
        response.raise_for_status()  # 检查请求是否成功
        
        # 生成随机文件名
        random_file_name = generate_random_file_name()
        
        # 将数据写入随机命名的.dart文件
        with open(random_file_name, 'w', encoding='utf-8') as file:
            file.write(response.text)
        
        print(f'数据已成功保存到: {random_file_name}')
        return random_file_name
    except Exception as e:
        print(f'获取网络数据时发生错误: {e}')
        raise

def generate_random_file_name():
    """
    生成随机.dart文件名
    """
    # 生成10个字符的随机字符串
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f'/workspace/{random_string}.dart'

# 示例使用
if __name__ == "__main__":
    # 示例：获取一个公共API的数据（这里使用JSONPlaceholder作为示例）
    url = 'https://jsonplaceholder.typicode.com/posts/1'
    
    try:
        file_name = fetch_and_save_network_data(url)
        print(f'文件保存成功: {file_name}')
    except Exception as e:
        print(f'执行失败: {e}')