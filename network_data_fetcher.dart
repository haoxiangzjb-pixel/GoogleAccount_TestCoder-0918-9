import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包进行网络请求
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    // 生成随机字母 (a-z, A-Z) 或数字 (0-9)
    int charCode = random.nextInt(62);
    if (charCode < 26) {
      // 小写字母
      randomString += String.fromCharCode(charCode + 97);
    } else if (charCode < 52) {
      // 大写字母
      randomString += String.fromCharCode(charCode - 26 + 65);
    } else {
      // 数字
      randomString += String.fromCharCode(charCode - 52 + 48);
    }
  }
  
  return '/workspace/${randomString}.dart';
}

/// 使用示例
void main() async {
  try {
    // 使用示例URL，您可以替换为您想要的任何URL
    String url = 'https://httpbin.org/json'; // 这是一个返回JSON的测试API
    String fileName = await fetchAndSaveNetworkData(url);
    print('成功获取并保存数据到: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}