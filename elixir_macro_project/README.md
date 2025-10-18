# Elixir宏打印编译时信息

这个项目演示了如何定义一个Elixir宏，该宏在编译时打印信息并将其保存到随机命名的.ex文件中。

## 项目结构

- `lib/macro_with_compile_info.ex` - 包含宏定义的模块
- `lib/example.ex` - 使用宏的示例模块
- 随机命名的.ex文件 - 保存编译时信息的文件

## 宏功能

`MacroWithCompileInfo.print_compile_time_info/1` 宏在编译时执行以下操作：

1. 收集编译时信息（文件、行号、模块、函数、时间戳等）
2. 将信息打印到控制台
3. 生成随机文件名
4. 将编译时信息保存到随机命名的.ex文件中

## 编译时信息包含

- 文件路径
- 行号
- 模块名
- 函数名
- 时间戳
- 节点信息

## 使用方法

```elixir
defmodule Example do
  require MacroWithCompileInfo

  def test_function do
    MacroWithCompileInfo.print_compile_time_info("这是一个测试消息")
    :ok
  end
end
```

## 编译

运行 `mix compile` 来编译项目，宏将在编译时执行并生成随机命名的.ex文件。

## 文件生成

每次编译时，宏都会生成一个随机命名的.ex文件（例如：`67397ab39c25f1dd5121dfbc0694bd3e.ex`），其中包含编译时信息。