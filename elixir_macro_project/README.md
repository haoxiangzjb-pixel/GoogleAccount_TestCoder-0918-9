# Elixir宏：打印编译时信息

## 概述

此项目包含一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 文件说明

- `print_compile_info.ex`: 包含宏定义的主模块
- `test_macro.exs`: 测试宏使用的示例文件
- `README.md`: 本说明文件

## 宏功能说明

`PrintCompileInfo.print_compile_time_info/1` 宏具有以下功能：

1. 在编译时获取当前时间戳
2. 生成随机文件名（使用加密安全的随机字节）
3. 收集编译时上下文信息（文件名、模块名、函数名等）
4. 打印编译时信息到控制台
5. 将编译时信息保存到随机命名的.ex文件中

## 宏实现细节

```elixir
defmacro print_compile_time_info(message) do
  # 获取当前时间戳作为基本信息
  timestamp = DateTime.utc_now() |> DateTime.to_string()
  
  # 生成随机文件名
  random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
  filename = "compile_info_#{random_suffix}.ex"
  
  # 获取编译时上下文信息
  context_info = %{
    file: __CALLER__.file,
    module: __CALLER__.module,
    function: __CALLER__.function,
    timestamp: timestamp
  }
  
  # 构建要保存的信息
  info_to_save = %{
    message: message,
    context: context_info,
    compile_time: timestamp
  }
  
  # 打印编译时信息
  IO.puts("编译时信息:")
  IO.puts("  消息: #{inspect(message)}")
  IO.puts("  文件: #{context_info.file}")
  IO.puts("  模块: #{context_info.module}")
  IO.puts("  函数: #{context_info.function}")
  IO.puts("  时间戳: #{context_info.timestamp}")
  IO.puts("  随机文件名: #{filename}")
  
  # 将信息写入随机命名的文件
  file_content = """
  # 编译时生成的信息文件
  # 生成时间: #{timestamp}
  
  %{
    message: #{inspect(message)},
    context: %{
      file: #{inspect(context_info.file)},
      module: #{inspect(context_info.module)},
      function: #{inspect(context_info.function)},
      timestamp: #{inspect(context_info.timestamp)}
    },
    compile_time: #{inspect(timestamp)}
  }
  """
  
  File.write!(filename, file_content)
  IO.puts("信息已保存到: #{filename}")
  
  # 返回一个简单的值，因为宏必须返回有效的Elixir AST
  quote do
    unquote(inspect(info_to_save))
  end
end
```

## 使用方法

要使用此宏，请按照以下步骤操作：

1. 将 `print_compile_info.ex` 文件添加到您的Elixir项目中
2. 在需要使用宏的模块中引用该文件或将其添加到编译路径中
3. 调用宏：`PrintCompileInfo.print_compile_time_info("您的消息")`

例如：
```elixir
defmodule TestModule do
  def test_function do
    PrintCompileInfo.print_compile_time_info("这是测试消息")
  end
end
```

## 预期输出

当编译包含宏调用的代码时，您将看到类似以下的输出：
```
编译时信息:
  消息: "这是一个测试消息"
  文件: /path/to/your/file.ex
  模块: TestModule
  函数: {:test_function, 0}
  时间戳: 2023-01-01T12:00:00.000000Z
  随机文件名: compile_info_a1b2c3d4e5f6.ex
信息已保存到: compile_info_a1b2c3d4e5f6.ex
```

同时，将在当前目录中创建一个随机命名的.ex文件，其中包含编译时信息。

## 注意事项

- 宏在编译时执行，因此所有信息都是在代码编译期间收集的
- 生成的文件名使用加密安全的随机数生成器，确保唯一性
- 宏返回的信息可以用于在运行时访问编译时数据