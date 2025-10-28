import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] 是要获取数据的网络地址
/// [directory] 是保存文件的目录，默认为当前目录
Future<String> fetchAndSaveNetworkData(String url, {String directory = '.'}) async {
  try {
    // 创建HttpClient实例
    final client = HttpClient();
    
    // 发起GET请求
    final request = await client.getUrl(Uri.parse(url));
    // 添加User-Agent头部以避免某些服务器的限制
    request.headers.set('User-Agent', 'Dart HttpClient');
    final response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      client.close();
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    final filePath = '$directory/$randomFileName';
    
    // 将数据写入文件
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $filePath');
    return filePath;
  } catch (e) {
    print('获取或保存数据时发生错误: $e');
    rethrow;
  }
}

/// 主函数示例
void main() async {
  // 示例：获取一个公共API的数据并保存
  try {
    // 使用一个示例API（HTTPBin）来演示功能
    final savedFilePath = await fetchAndSaveNetworkData(
      'https://httpbin.org/json',
      directory: '/workspace'
    );
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('执行失败: $e');
  }
  
  // 如果您想获取其他类型的网络数据，可以更改URL
  // 例如获取GitHub API数据：
  // await fetchAndSaveNetworkData('https://api.github.com/users/octocat');
}