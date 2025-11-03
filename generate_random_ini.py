import random
import string
import os

def generate_random_filename(extension=".ini"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

# 随机INI配置文件内容
ini_content = """# 应用程序配置文件
# 这是一个随机命名的INI配置文件，包含各种配置选项

[database]
# 数据库连接设置
host = localhost
port = 5432
username = admin
password = secret123
database_name = myapp_db

[server]
# 服务器配置
host = 0.0.0.0
port = 8080
debug = true
max_connections = 100

[logging]
# 日志配置
level = INFO
file_path = /var/log/myapp.log
max_size = 10MB
backup_count = 5

[security]
# 安全相关配置
enable_ssl = true
session_timeout = 3600
allowed_origins = http://localhost:3000,https://example.com
"""

# 生成随机文件名
random_filename = generate_random_filename()
file_path = os.path.join("/workspace", random_filename)

# 写入文件
with open(file_path, 'w', encoding='utf-8') as f:
    f.write(ini_content)

print(f"随机命名的INI文件已创建: {file_path}")