# 测试宏的使用
Code.require_file("print_compile_info.ex")

# 使用宏
IO.puts("开始测试宏...")

# 调用宏，这将在编译时执行并打印信息
result = PrintCompileInfo.test_macro()

IO.puts("宏返回的结果: #{result}")

# 另一个使用宏的示例
IO.puts("\n直接使用宏:")
PrintCompileInfo.print_compile_time_info("直接调用宏的测试消息")