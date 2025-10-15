# 网络数据获取器

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart` - 主程序文件，包含异步函数来获取网络数据并保存到随机命名的.dart文件
- `pubspec.yaml` - Dart项目配置文件，包含项目依赖

## 功能

- `fetchAndSaveNetworkData(String url)` - 异步获取指定URL的数据并保存到随机命名的.dart文件
- `_generateRandomFileName()` - 生成随机的.dart文件名
- 使用http包进行网络请求

## 使用方法

1. 首先确保已安装Dart SDK
2. 安装依赖：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 依赖项

- `http: ^0.13.5` - 用于进行HTTP请求

## 示例

程序使用 `https://httpbin.org/json` 作为示例URL，这是一个返回JSON数据的测试API。

程序运行后会：
1. 从指定URL获取数据
2. 生成一个随机文件名（例如：abcd1234.dart）
3. 将获取的数据保存到该文件中
4. 输出保存文件的路径