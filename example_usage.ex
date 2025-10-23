# 引入宏定义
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

  def test_macro do
    CompilerInfoMacro.print_compile_time_info("来自函数的编译时信息")
    :ok
  end
end

# 测试宏的使用
IO.puts("示例模块编译完成")