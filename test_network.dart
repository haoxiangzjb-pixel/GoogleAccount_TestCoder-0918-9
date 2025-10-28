import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 简化版本用于测试网络连接
Future<String> testNetworkConnection(String url) async {
  try {
    print('尝试连接到: $url');
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    request.headers.set('User-Agent', 'Dart HttpClient');
    final response = await request.close();
    
    print('响应状态码: ${response.statusCode}');
    
    if (response.statusCode == 200) {
      final responseBody = await response.transform(utf8.decoder).join();
      print('响应长度: ${responseBody.length} 字符');
      
      // 生成随机文件名并保存
      final random = Random();
      final randomFileName = 'data_${random.nextInt(100000)}.dart';
      final filePath = '/workspace/$randomFileName';
      
      final file = File(filePath);
      await file.writeAsString(responseBody);
      
      print('数据已保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

void main() async {
  try {
    await testNetworkConnection('http://httpbin.org/json');
    print('测试成功完成');
  } catch (e) {
    print('测试失败: $e');
  }
}