# 编译时调试信息文件
# 生成时间: 2025-10-23 12:56:50.047935Z

defmodule DebugCompileInfo do
  def get_debug_info do
    %{compile_time: ~U[2025-10-23 12:56:50.047840Z], context: "函数内部上下文", file: "/workspace/example_usage.ex", function: :hello, line: 13, module: Example}
  end

  def print_info do
    info = get_debug_info()
    IO.puts("调试信息:")
    IO.puts("  模块: #{inspect(info[:module])}")
    IO.puts("  函数: #{info[:function]}")
    IO.puts("  文件: #{info[:file]}")
    IO.puts("  行号: #{info[:line]}")
    IO.puts("  上下文: #{inspect(info[:context])}")
    IO.puts("  编译时间: #{info[:compile_time]}")
  end
end
