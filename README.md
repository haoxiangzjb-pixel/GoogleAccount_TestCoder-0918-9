# Elixir宏模拟实现

本项目展示了如何模拟Elixir宏在编译时收集和记录信息的功能。

## 文件说明

1. `compile_info_macro.ex` - 原始的Elixir宏代码（理论实现）
2. `elixir_macro_simulation.py` - Python脚本，模拟Elixir宏的功能
3. `compile_info_*.ex` - 由脚本生成的随机命名的.ex文件

## Elixir宏的概念

Elixir宏是一种在编译时执行的代码，允许在编译期间生成或修改代码。它们提供了强大的元编程能力。

### 原始Elixir宏代码特点

- 使用`defmacro`定义宏
- 使用`__CALLER__`获取调用上下文信息
- 使用`quote`和`unquote`生成代码
- 在编译时执行并生成输出

### Python模拟实现

由于环境中没有Elixir，使用Python脚本模拟了Elixir宏的功能：

- 收集文件路径、行号、模块名等信息
- 生成随机命名的.ex文件
- 在运行时打印信息（模拟编译时打印）
- 将信息保存到文件中

## 运行结果

运行`python3 elixir_macro_simulation.py`会生成两个随机命名的.ex文件，每个文件都包含模拟的编译时信息。

## 随机命名策略

使用时间戳和随机数生成唯一文件名，格式为：`compile_info_{timestamp}_{random}.ex`