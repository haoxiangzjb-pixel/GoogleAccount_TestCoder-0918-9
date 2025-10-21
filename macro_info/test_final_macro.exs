# Test file to demonstrate the final compile-time info macro
# First, compile the PrintCompileInfo module
Code.compile_file("print_compile_info_final.ex")

defmodule TestModule do
  require PrintCompileInfo

  def test_function do
    PrintCompileInfo.print_compile_info()
    IO.puts("This is inside the test function")
  end

  def another_function do
    PrintCompileInfo.print_compile_info()
    IO.puts("This is inside another function")
  end
end

# Call the functions to trigger the macro
TestModule.test_function()
TestModule.another_function()