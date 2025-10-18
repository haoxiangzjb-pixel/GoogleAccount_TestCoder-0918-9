defmodule MacroWithCompileInfo do
  @moduledoc """
  定义一个宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(message) do
    # 获取编译时信息
    compile_time_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      timestamp: DateTime.utc_now() |> DateTime.to_string(),
      node: Node.self()
    }

    # 创建包含编译时信息的消息
    full_message = %{
      message: message,
      compile_info: compile_time_info
    }

    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.inspect(full_message)

    # 生成随机文件名
    random_filename = 
      :crypto.strong_rand_bytes(16) 
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")

    # 准备要保存的数据
    data_to_save = %{
      message: message,
      compile_info: compile_time_info,
      saved_at: DateTime.utc_now() |> DateTime.to_string()
    }

    # 将信息保存到随机命名的文件中
    file_path = Path.join(File.cwd!(), random_filename)
    File.write!(file_path, "Compiled at: #{data_to_save.saved_at}\nMessage: #{inspect(data_to_save.message)}\nCompile Info: #{inspect(data_to_save.compile_info)}\n")
    
    IO.puts("编译时信息已保存到文件: #{file_path}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir语法
    quote do
      unquote(message)
    end
  end
end