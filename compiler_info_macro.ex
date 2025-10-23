defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(message) do
    # 获取当前时间戳用于生成随机文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时输出信息
    IO.puts("编译时信息: #{inspect(message)}")
    IO.puts("生成的文件名: #{filename}")

    # 准备要写入文件的内容
    content = """
    # 编译时生成的文件
    # 生成时间: #{DateTime.utc_now()}
    # 编译信息: #{inspect(message)}

    defmodule CompileInfo do
      def get_info do
        %{
          timestamp: #{timestamp},
          message: #{inspect(message)},
          generated_file: "#{filename}"
        }
      end
    end
    """

    # 将信息写入随机命名的文件
    File.write!(filename, content)
    IO.puts("信息已保存到文件: #{filename}")

    # 宏返回的AST（这里简单返回传入的消息）
    quote do
      unquote(message)
    end
  end

  # 辅助宏，提供更多编译时信息
  defmacro debug_compile_info(context \\ nil) do
    # 获取当前模块、函数等信息
    module = __CALLER__.module
    function = elem(__CALLER__.function || {:unknown, 0}, 0)
    file = __CALLER__.file
    line = __CALLER__.line

    # 生成随机文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "debug_info_#{timestamp}_#{random_suffix}.ex"

    info = %{
      module: module,
      function: function,
      file: file,
      line: line,
      context: context,
      compile_time: DateTime.utc_now()
    }

    # 编译时输出
    IO.puts("=== 编译时调试信息 ===")
    IO.puts("模块: #{inspect(module)}")
    IO.puts("函数: #{function}")
    IO.puts("文件: #{file}")
    IO.puts("行号: #{line}")
    IO.puts("上下文: #{inspect(context)}")
    IO.puts("=====================")

    # 准备文件内容
    content = """
    # 编译时调试信息文件
    # 生成时间: #{DateTime.utc_now()}

    defmodule DebugCompileInfo do
      def get_debug_info do
        #{inspect(info)}
      end

      def print_info do
        info = get_debug_info()
        IO.puts("调试信息:")
        IO.puts("  模块: \#{inspect(info[:module])}")
        IO.puts("  函数: \#{info[:function]}")
        IO.puts("  文件: \#{info[:file]}")
        IO.puts("  行号: \#{info[:line]}")
        IO.puts("  上下文: \#{inspect(info[:context])}")
        IO.puts("  编译时间: \#{info[:compile_time]}")
      end
    end
    """

    # 写入文件
    File.write!(filename, content)
    IO.puts("调试信息已保存到: #{filename}")

    # 返回一个简单的AST
    quote do
      IO.puts("编译时调试信息已记录")
    end
  end
end