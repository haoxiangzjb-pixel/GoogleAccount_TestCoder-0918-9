import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] 网络请求的URL
/// [outputDir] 保存文件的目录路径，默认为当前目录
Future<String> fetchAndSaveData(String url, {String outputDir = '.'}) async {
  try {
    // 导入http包获取网络数据
    HttpClient client = HttpClient();
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    
    // 添加请求头以避免被服务器拒绝
    request.headers.add('User-Agent', 'Dart HttpClient');
    
    HttpClientResponse response = await request.close();

    if (response.statusCode != 200) {
      throw Exception('HTTP request failed with status: ${response.statusCode}');
    }

    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = '$outputDir/$randomFileName.dart';

    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);

    print('Data successfully saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join('');
  return 'data_$randomString';
}

/// 示例使用函数
Future<void> main() async {
  // 示例URL - 使用httpbin.org测试服务
  String url = 'https://httpbin.org/json';
  
  try {
    String savedFilePath = await fetchAndSaveData(url, outputDir: '/workspace');
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}