# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

1. `print_compile_time_info/1` - 打印编译时信息并保存到随机命名的.ex文件
2. `debug_compile_info/1` - 记录更详细的编译时调试信息，包括模块、函数、文件、行号等

## 宏定义

`CompilerInfoMacro` 模块包含两个宏：

- `print_compile_time_info(message)` - 记录简单消息
- `debug_compile_info(context \\ nil)` - 记录详细调试信息

## 使用方法

```elixir
defmodule Example do
  require CompilerInfoMacro

  # 使用宏打印编译时信息
  CompilerInfoMacro.print_compile_time_info("这是一个编译时消息")

  # 使用调试宏
  CompilerInfoMacro.debug_compile_info("示例上下文")

  def hello do
    # 在函数内部使用调试宏
    CompilerInfoMacro.debug_compile_info("函数内部上下文")
    "Hello, World!"
  end
end
```

## 编译和运行

```bash
elixirc compiler_info_macro.ex
elixir -r compiler_info_macro.ex example_usage.ex
```

## 输出

宏在编译时会：
1. 打印信息到控制台
2. 生成随机命名的.ex文件（如 `compile_info_TIMESTAMP_RANDOM.ex` 或 `debug_info_TIMESTAMP_RANDOM.ex`）
3. 文件中包含编译时信息，可以作为模块被引用

## 生成的文件

每次编译时，宏会生成随机命名的.ex文件，其中包含：
- 编译时间戳
- 相关的上下文信息
- 一个可以被调用的模块，用于访问这些信息

这些文件可以作为Elixir模块使用，允许在运行时访问编译时收集的信息。