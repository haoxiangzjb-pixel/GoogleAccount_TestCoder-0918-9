import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：从指定URL获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http库以进行网络请求
    // 注意：在实际项目中需要在pubspec.yaml中添加http依赖
    // import 'package:http/http.dart' as http;
    
    // 模拟网络请求 - 在实际使用中替换为真实的网络请求
    print('Fetching data from: $url');
    
    // 为了演示，我们模拟获取一些数据
    var simulatedData = {
      'status': 'success',
      'data': {
        'message': 'This is simulated network data',
        'timestamp': DateTime.now().toIso8601String(),
        'randomNumber': Random().nextInt(1000),
      }
    };
    
    // 实际项目中应该使用以下代码进行网络请求：
    /*
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    final Map<String, dynamic> jsonData = jsonDecode(response.body);
    */
    
    // 使用模拟数据
    final Map<String, dynamic> jsonData = simulatedData;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    String filePath = '$saveDirectory/$randomFileName.dart';
    
    // 将数据转换为Dart代码格式
    String dartCode = _convertDataToDartCode(jsonData, url);
    
    // 写入文件
    File file = File(filePath);
    await file.writeAsString(dartCode);
    
    print('Data successfully saved to: $filePath');
    
    return filePath;
  } catch (e) {
    print('Error in fetchAndSaveNetworkData: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join('');
  return 'network_data_$randomString';
}

/// 将获取的数据转换为Dart代码格式
String _convertDataToDartCode(Map<String, dynamic> data, String sourceUrl) {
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

// Example usage:
// void main() {
//   print('Data from: \${NetworkData.sourceUrl}');
//   print('Generated at: \${NetworkData.generatedAt}');
//   print('Raw data: \${NetworkData.rawData}');
//   print('Parsed data: \${NetworkData.getData()}');
// }
''';
}

/// 真实的网络请求版本（需要http包）
/// 在实际项目中，请在pubspec.yaml中添加依赖：
/// dependencies:
///   http: ^0.13.5
/*
Future<String> fetchAndSaveNetworkDataReal(String url, {String? directory}) async {
  final http.Client client = http.Client();
  
  try {
    final response = await client.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    final Map<String, dynamic> jsonData = jsonDecode(response.body);
    
    String randomFileName = _generateRandomFileName();
    String saveDirectory = directory ?? Directory.current.path;
    String filePath = '\$saveDirectory/\$randomFileName.dart';
    
    String dartCode = _convertDataToDartCode(jsonData, url);
    
    File file = File(filePath);
    await file.writeAsString(dartCode);
    
    return filePath;
  } finally {
    client.close();
  }
}
*/

/// 示例用法
void main() async {
  try {
    // 示例：从一个API获取数据并保存
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    
    print('File saved at: \$savedFilePath');
    
    // 也可以指定保存目录
    // String savedFilePath2 = await fetchAndSaveNetworkData(
    //   'https://api.example.com/data', 
    //   directory: '/path/to/directory'
    // );
  } catch (e) {
    print('Error occurred: \$e');
  }
}