import json
import random
import string
from datetime import datetime

# 模拟数据
simulated_data = {
    'status': 'success',
    'data': {
        'message': 'This is simulated network data',
        'timestamp': datetime.now().isoformat(),
        'randomNumber': random.randint(1, 1000),
        'items': [
            {'id': 1, 'name': 'Item 1'},
            {'id': 2, 'name': 'Item 2'},
        ]
    }
}

# 生成随机文件名
random_string = ''.join(random.choices(string.ascii_lowercase + '0123456789', k=10))
random_filename = f'network_data_{random_string}.dart'

# 转义单引号
escaped_json = json.dumps(simulated_data, indent=2).replace("'", "\\'")

# 获取当前时间戳
current_time = datetime.now().isoformat()

# 创建Dart代码
dart_code = f"""// Generated Dart file from network data
// Source URL: https://api.example.com/data
// Generated at: {current_time}

/// Data fetched from network
class NetworkData {{
  static const String sourceUrl = 'https://api.example.com/data';
  static const String generatedAt = '{current_time}';
  
  /// Raw JSON data
  static const String rawData = '''{escaped_json}''';
  
  /// Parsed data as Map
  static Map<String, dynamic> getData() {{
    return {escaped_json};
  }}
  
  /// Get specific field from data
  static dynamic getField(String key) {{
    return getData()[key];
  }}
}}
"""

# 写入文件
with open(random_filename, 'w') as f:
    f.write(dart_code)

print(f'随机命名的.dart文件已创建: {random_filename}')