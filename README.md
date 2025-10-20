# Dart 网络数据获取器

这个程序演示了如何使用Dart异步函数从网络获取数据并将其保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步网络请求和文件保存功能
- `pubspec.yaml`: 项目配置文件，包含依赖项

## 功能特性

1. 异步网络数据获取
2. 生成随机命名的.dart文件
3. 将网络数据转换为Dart代码格式
4. 错误处理机制

## 使用方法

### 安装Dart

首先确保系统中已安装Dart SDK。如果未安装，可以通过以下方式安装：

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install dart

# 或使用包管理器如chocolatey (Windows) 或 homebrew (macOS)
```

### 运行程序

```bash
# 获取依赖
dart pub get

# 运行程序
dart network_data_fetcher.dart
```

### 在项目中使用

在您的Dart项目中，您可以调用 `fetchAndSaveNetworkData` 函数：

```dart
import 'network_data_fetcher.dart';

void main() async {
  try {
    String savedFile = await fetchAndSaveNetworkData('https://api.example.com/data');
    print('Data saved to: $savedFile');
  } catch (e) {
    print('Error: $e');
  }
}
```

## 依赖项

此项目使用了 `http` 包进行网络请求。要添加到您的项目中，请在 `pubspec.yaml` 中添加：

```yaml
dependencies:
  http: ^0.13.5
```

## 注意事项

- 模拟版本会在没有网络请求的情况下生成示例数据
- 实际使用时，请取消注释网络请求相关代码并注释掉模拟数据部分
- 生成的.dart文件包含从网络获取的数据，以Dart类的形式组织