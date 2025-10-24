import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：从网络获取数据并保存到随机命名的.dart文件中
/// 使用Dart内置的HttpClient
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
    
    // 生成随机文件名（使用时间戳和随机数组合以确保唯一性）
    final random = Random();
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomFileName = 'data_${timestamp}_${random.nextInt(1000000)}.dart';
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

/// 示例函数：演示如何使用异步函数
Future<void> main() async {
  // 示例URL - 实际使用时替换为真实的API端点
  const exampleUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    print('开始获取网络数据...');
    final savedFilePath = await fetchAndSaveNetworkData(exampleUrl);
    print('操作完成，文件路径: $savedFilePath');
    
    // 验证文件是否已创建
    final file = File(savedFilePath);
    if (await file.exists()) {
      print('文件大小: ${await file.length()} 字节');
      print('前100个字符预览:');
      final content = await file.readAsString();
      print(content.length > 100 ? content.substring(0, 100) + '...' : content);
    }
  } catch (e) {
    print('操作失败: $e');
  }
}