defmodule PrintCompileInfo do
  @moduledoc """
  模块包含一个宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。
  """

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
  
  # 辅助函数：用于测试宏
  def test_macro do
    print_compile_time_info("这是一个测试消息")
  end
end