import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// [url] 网络数据的URL地址
/// 返回生成的文件路径
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在获取网络数据: $url');
    
    // 发送HTTP请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = 'output/$randomFileName.dart';
      
      // 确保输出目录存在
      Directory outputDir = Directory('output');
      if (!outputDir.existsSync()) {
        outputDir.createSync();
      }
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return randomString;
}

// 示例使用
void main() async {
  // 示例：获取一个公共API的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String filePath = await fetchAndSaveNetworkData(url);
    print('成功保存文件: $filePath');
    
    // 读取并显示文件内容
    String content = await File(filePath).readAsString();
    print('文件内容:');
    print(content);
  } catch (e) {
    print('执行失败: $e');
  }
}