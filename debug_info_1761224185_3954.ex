# 编译时调试信息文件
# 生成时间: 2025-10-23 12:56:25.242565Z

defmodule DebugCompileInfo do
  def get_debug_info do
    unquote(Macro.escape(info))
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
