import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    HttpClient client = HttpClient();
    
    // 发起GET请求
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${DateTime.now().millisecondsSinceEpoch}_$randomString.dart';
}

/// 示例使用
void main() async {
  try {
    // 示例：获取一个JSON API的数据并保存
    String fileName = await fetchAndSaveNetworkData('https://jsonplaceholder.typicode.com/posts/1');
    print('成功获取并保存数据到: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}