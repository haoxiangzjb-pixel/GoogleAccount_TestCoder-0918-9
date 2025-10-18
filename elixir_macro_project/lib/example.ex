defmodule Example do
  require MacroWithCompileInfo

  def test_function do
    MacroWithCompileInfo.print_compile_time_info("这是一个测试消息")
    :ok
  end

  def another_test do
    MacroWithCompileInfo.print_compile_time_info("另一个测试消息")
    :done
  end
end