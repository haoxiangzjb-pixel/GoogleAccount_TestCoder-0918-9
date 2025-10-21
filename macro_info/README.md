# Elixir Compile-Time Information Macro

This project demonstrates an Elixir macro that captures and prints compile-time information, then saves it to a randomly named `.ex` file.

## Features

- Captures compile-time information including:
  - File name
  - Module name
  - Function name and arity
  - Line number
  - Timestamp
- Prints the information to the console during compilation
- Saves the information to a randomly named `.ex` file (format: `compile_info_XXXXXXXXXXXXXXXX.ex`)
- The generated file contains a valid Elixir module with the captured information

## Files

- `print_compile_info_final.ex`: Contains the `PrintCompileInfo` module with the `print_compile_info/0` macro
- `test_final_macro.exs`: Test file demonstrating the macro usage
- Generated files: Randomly named `.ex` files containing compile-time information

## Usage

1. Require the `PrintCompileInfo` module
2. Call `PrintCompileInfo.print_compile_info()` wherever you want to capture compile-time information
3. The macro will print information to the console and save it to a randomly named file

## Example Output

When you run the test file, you'll see output like:

```
Compile-time information:
File: "/workspace/macro_info/test_final_macro.exs"
Module: TestModule
Function: {:test_function, 0}
Line: 9
Timestamp: 2025-10-21T18:23:20.708572Z
Compile-time information saved to: compile_info_e88f4007eab0178b.ex
```

And a file named something like `compile_info_e88f4007eab0178b.ex` will be created with content like:

```elixir
# Compile-time information saved at 2025-10-21T18:23:20.708572Z
# Generated file: compile_info_e88f4007eab0178b.ex

defmodule CompileInfo do
  def get_info do
    %{file: "/workspace/macro_info/test_final_macro.exs", function: {:test_function, 0}, line: 9, module: TestModule, timestamp: ~U[2025-10-21 18:23:20.708572Z]}
  end
end
```