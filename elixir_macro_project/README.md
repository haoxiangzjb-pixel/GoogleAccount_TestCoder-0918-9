# Elixir Macro to Print Compile-Time Information

This project demonstrates an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## Files in this project:

- `macro_printer.ex`: Contains the `MacroPrinter` module with the `print_compile_info/1` macro
- `test_macro.ex`: Demonstrates how to use the macro
- `mix.exs`: Mix project file

## How the macro works:

The `print_compile_info/1` macro does the following:

1. Gathers compile-time information using `__CALLER__`:
   - Module name
   - File name
   - Line number
   - Current timestamp
   - Node information
   - Elixir and OTP versions

2. Prints the compile-time information to the console

3. Generates a random filename in the format `compile_info_[random_string].ex`

4. Saves the compile-time information to the randomly named file

5. Returns the compile-time information as an escaped macro value

## Example Usage:

```elixir
defmodule TestModule do
  require MacroPrinter

  # Using the macro to print compile-time info and save to a random file
  MacroPrinter.print_compile_info(__MODULE__)

  def test_function do
    "This is a test function"
  end
end
```

When this code is compiled, the macro will:
- Print compile-time information to the console
- Create a file like `compile_info_a1b2c3d4e5f6.ex` with the compile-time data

## To run this project:

1. Install Elixir
2. Navigate to this directory
3. Compile the files: `elixir -c macro_printer.ex test_macro.ex`
4. You should see the compile-time information printed and a new file created with the information

The macro demonstrates Elixir's powerful metaprogramming capabilities, allowing you to generate code and perform actions at compile time.