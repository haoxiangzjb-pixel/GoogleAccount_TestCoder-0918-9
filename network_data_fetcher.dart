import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：从网络获取数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HTTP客户端
    final client = HttpClient();
    
    // 发起GET请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    final filePath = '/workspace/$randomFileName';
    
    // 将数据写入随机命名的.dart文件
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 使用http包的替代实现（需要添加http依赖）
Future<String> fetchAndSaveNetworkDataWithHttp(String url) async {
  // 注意：要使用这个函数，需要在pubspec.yaml中添加 http: ^0.13.5 依赖
  // import 'package:http/http.dart' as http;
  
  try {
    // final response = await http.get(Uri.parse(url));
    // 
    // if (response.statusCode != 200) {
    //   throw Exception('HTTP请求失败，状态码: ${response.statusCode}');
    // }
    // 
    // final responseBody = response.body;
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    final filePath = '/workspace/$randomFileName';
    
    // 模拟数据 - 在实际实现中，这里会是网络响应的内容
    final simulatedData = '''
// 网络数据获取示例
// 来源: $url
// 获取时间: ${DateTime.now()}

const networkData = r"""
{
  "example": "This would be the actual network response",
  "status": "success",
  "timestamp": "${DateTime.now()}"
}
""';
''';
    
    // 将数据写入随机命名的.dart文件
    final file = File(filePath);
    await file.writeAsString(simulatedData);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 示例函数：演示如何使用异步函数
Future<void> main() async {
  // 示例URL - 实际使用时替换为真实的API端点
  const exampleUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    print('开始获取网络数据...');
    final savedFilePath = await fetchAndSaveNetworkDataWithHttp(exampleUrl);
    print('操作完成，文件路径: $savedFilePath');
  } catch (e) {
    print('操作失败: $e');
  }
}