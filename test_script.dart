import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 这是一个简化的测试脚本，演示如何生成随机命名的.dart文件
/// 实际的网络请求部分被模拟，因为环境中可能没有Dart SDK
void main() {
  print('运行网络数据获取器演示...');
  
  // 模拟网络数据获取
  var simulatedData = {
    'status': 'success',
    'data': {
      'message': 'This is simulated network data',
      'timestamp': DateTime.now().toIso8601String(),
      'randomNumber': Random().nextInt(1000),
      'items': [
        {'id': 1, 'name': 'Item 1'},
        {'id': 2, 'name': 'Item 2'},
      ]
    }
  };
  
  // 生成随机文件名
  String randomFileName = generateRandomFileName();
  String filePath = './$randomFileName.dart';
  
  // 将数据转换为Dart代码格式
  String dartCode = convertDataToDartCode(simulatedData, 'https://api.example.com/data');
  
  // 写入文件
  File file = File(filePath);
  file.writeAsStringSync(dartCode);
  
  print('随机命名的.dart文件已创建: $filePath');
  print('文件内容预览:');
  print(dartCode.substring(0, min(500, dartCode.length)));
  print('...');
}

/// 生成随机文件名
String generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join('');
  return 'network_data_$randomString';
}

/// 将获取的数据转换为Dart代码格式
String convertDataToDartCode(Map<String, dynamic> data, String sourceUrl) {
  String jsonString = JsonEncoder.withIndent('  ').convert(data);
  
  return '''// Generated Dart file from network data
// Source URL: $sourceUrl
// Generated at: ${DateTime.now().toIso8601String()}

/// Data fetched from network
class NetworkData {
  static const String sourceUrl = '$sourceUrl';
  static const String generatedAt = '${DateTime.now().toIso8601String()}';
  
  /// Raw JSON data
  static const String rawData = '''${jsonString.replaceAll("'", "\\'")}''';
  
  /// Parsed data as Map
  static Map<String, dynamic> getData() {
    return ${jsonString};
  }
  
  /// Get specific field from data
  static dynamic getField(String key) {
    return getData()[key];
  }
}
''';
}