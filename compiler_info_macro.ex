defmodule CompilerInfoMacro do
  @moduledoc """
  Defines a macro that prints compile-time information and saves it to a randomly named .ex file.
  """

  defmacro print_compile_info(module_name \\ nil) do
    # 获取编译时信息
    file = __CALLER__.file
    line = __CALLER__.line
    module = module_name || __CALLER__.module
    time = DateTime.utc_now() |> DateTime.to_string()
    
    # 生成随机文件名
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "compile_info_#{random_suffix}.ex"
    
    # 准备信息内容
    info_content = %{
      module: module,
      file: file,
      line: line,
      compile_time: time,
      random_file: filename
    }
    
    # 打印编译时信息
    IO.puts("=== Compile-time Information ===")
    IO.puts("Module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Compile Time: #{time}")
    IO.puts("===============================")
    
    # 将信息保存到随机命名的.ex文件中
    file_content = """
    # Compile-time Information
    # Generated at: #{time}
    
    %{
      module: #{inspect(module)},
      file: #{inspect(file)},
      line: #{inspect(line)},
      compile_time: #{inspect(time)},
      random_file: #{inspect(filename)}
    }
    """
    
    File.write(filename, file_content)
    IO.puts("Compile-time information saved to: #{filename}")
    
    # 返回一个简单的值，因为宏需要返回有效的Elixir语法
    quote do
      unquote(Macro.escape(info_content))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfoMacro
  
  # 调用宏来打印编译时信息并保存到文件
  compile_info = CompilerInfoMacro.print_compile_info(__MODULE__)
  
  def get_compile_info do
    unquote(Macro.escape(compile_info))
  end
end