defmodule PrintCompileInfo do
  @moduledoc """
  Module containing a macro that prints compile-time information
  and saves it to a randomly named .ex file.
  """

  defmacro print_compile_info do
    # Get compile-time information
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line
    timestamp = DateTime.utc_now()

    # Generate random filename
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"

    # Compile-time information to save
    compile_info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: timestamp
    }

    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("File: #{inspect(file)}")
    IO.puts("Module: #{inspect(module)}")
    IO.puts("Function: #{inspect(function)}")
    IO.puts("Line: #{inspect(line)}")
    IO.puts("Timestamp: #{DateTime.to_iso8601(timestamp)}")

    # Create a proper Elixir module content with the actual values
    module_content = """
    # Compile-time information saved at #{DateTime.to_iso8601(timestamp)}
    # Generated file: #{filename}

    defmodule CompileInfo do
      def get_info do
        #{inspect(compile_info)}
      end
    end
    """

    File.write!(filename, module_content)
    IO.puts("Compile-time information saved to: #{filename}")

    # Return nil since we're just printing and saving info
    quote do
      nil
    end
  end
end