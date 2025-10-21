defmodule TestModule do
  require MacroPrinter

  # Using the macro to print compile-time info and save to a random file
  MacroPrinter.print_compile_info(__MODULE__)

  def test_function do
    "This is a test function"
  end
end