import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;

/// 异步获取网络数据并保存到随机命名的.dart文件
/// 
/// [url] - 要请求的网络地址
/// [directory] - 保存文件的目录（默认为当前工作目录）
/// 返回保存的文件路径
Future<String> fetchAndSaveData(String url, {String directory = '.'}) async {
  try {
    // 发起HTTP请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 生成随机文件名
    final fileName = 'data_${DateTime.now().millisecondsSinceEpoch}.dart';
    final filePath = path.join(directory, fileName);
    
    // 创建文件内容
    final content = _createDartFileContent(response.body);
    
    // 写入文件
    final file = File(filePath);
    await file.writeAsString(content, encoding: utf8);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 创建Dart文件内容
String _createDartFileContent(String data) {
  // 对数据进行转义，确保可以安全地放入字符串中
  final escapedData = jsonEncode(data);
  
  return '''// 自动生成的数据文件
// 创建时间: ${DateTime.now().toIso8601String()}

const String networkData = $escapedData;

void main() {
  print(networkData);
}
''';
}

/// 获取JSON格式的数据并保存为可导入的Dart文件
Future<String> fetchAndSaveJsonAsDart(String url, {String directory = '.'}) async {
  try {
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 解析JSON
    final jsonData = jsonDecode(response.body);
    
    // 生成随机文件名
    final fileName = 'data_${DateTime.now().millisecondsSinceEpoch}.dart';
    final filePath = path.join(directory, fileName);
    
    // 创建Dart代码
    final dartCode = _createImportableDartFile(jsonData);
    
    // 写入文件
    final file = File(filePath);
    await file.writeAsString(dartCode, encoding: utf8);
    
    print('JSON数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 创建可导入的Dart文件内容
String _createImportableDartFile(dynamic data) {
  final jsonString = JsonEncoder.withIndent('  ').convert(data);
  
  return '''// 自动生成的数据文件
// 创建时间: ${DateTime.now().toIso8601String()}

// 数据内容
final dynamic data = $jsonString;

// 导出数据以便其他模块使用
export 'data.dart';
''';
}

void main() async {
  // 示例用法
  try {
    // 获取纯文本数据
    final textUrl = 'https://api.github.com/users/github';
    final filePath = await fetchAndSaveData(textUrl);
    print('文件路径: $filePath');
    
    print('\n---\n');
    
    // 获取JSON数据
    final jsonUrl = 'https://jsonplaceholder.typicode.com/posts/1';
    final jsonFilePath = await fetchAndSaveJsonAsDart(jsonUrl);
    print('JSON文件路径: $jsonFilePath');
  } catch (e) {
    print('程序执行失败: $e');
  }
}
''',