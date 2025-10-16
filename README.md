# Elixir 宏：编译时信息打印器

这个项目包含一个Elixir宏，用于在编译时收集并保存信息到随机命名的.ex文件中。

## 功能

- 在编译时获取文件路径、行号、模块名和函数名
- 生成随机文件名以保存编译时信息
- 将信息同时打印到控制台和保存到文件

## 代码结构

### `CompileTimeInfoMacro` 模块

包含 `print_compile_time_info/0` 宏，它执行以下操作：

1. 使用 `__CALLER__` 获取编译时上下文信息
2. 生成随机文件名
3. 收集以下信息：
   - 文件路径
   - 行号
   - 模块名
   - 函数名
   - 时间戳
4. 将信息写入随机命名的.ex文件
5. 在编译时打印信息到控制台

### 使用方法

```elixir
defmodule ExampleModule do
  require CompileTimeInfoMacro

  def example_function do
    CompileTimeInfoMacro.print_compile_time_info()
  end
end
```

## 输出

每次调用宏时，它会在 `/workspace` 目录下创建一个随机命名的 `.ex` 文件，文件名格式为 `xxxxxxxxxxxxxxxxxxxx_compile_info.ex`，其中包含收集的编译时信息。

## 文件说明

- `macro_with_compile_time_info.ex` - 包含宏定义和使用示例的主文件
- `xxxxxxxxxxxxxxxxxxxx_compile_info.ex` - 自动生成的包含编译时信息的文件（多个）