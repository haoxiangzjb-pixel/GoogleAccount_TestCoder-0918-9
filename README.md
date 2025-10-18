# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `compiler_info_macro.ex`: 包含宏定义和使用示例的Elixir模块

## 宏功能

`CompilerInfoMacro.print_compile_info/1` 宏的功能包括：

1. 在编译时获取模块信息（模块名、文件路径、行号等）
2. 打印编译时信息到控制台
3. 生成一个随机命名的.ex文件（格式为 `compile_info_[随机字符串].ex`）
4. 将编译时信息保存到该文件中

## 使用方法

要使用这个宏，您需要：

1. 确保已安装Elixir环境
2. 运行命令: `elixir compiler_info_macro.ex`

运行后，您将看到控制台输出编译时信息，并且会生成一个随机命名的.ex文件。

## 代码结构

- `CompilerInfoMacro` 模块定义了 `print_compile_info/1` 宏
- `TestModule` 演示了如何使用该宏
- 宏使用 `__CALLER__` 获取编译时上下文信息
- 使用 `:crypto.strong_rand_bytes/1` 生成随机文件名后缀