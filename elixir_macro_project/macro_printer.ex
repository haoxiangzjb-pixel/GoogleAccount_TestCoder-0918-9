defmodule MacroPrinter do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info(module_name \\ nil) do
    # Get compile-time information
    file = __CALLER__.file
    line = __CALLER__.line
    module = module_name || __CALLER__.module
    
    # Generate compile-time information
    compile_info = %{
      module: module,
      file: file,
      line: line,
      timestamp: DateTime.utc_now(),
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }

    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("=========================")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("File: #{compile_info.file}")
    IO.puts("Line: #{compile_info.line}")
    IO.puts("Timestamp: #{compile_info.timestamp}")
    IO.puts("Node: #{compile_info.node}")
    IO.puts("Elixir Version: #{compile_info.elixir_version}")
    IO.puts("OTP Version: #{compile_info.otp_version}")
    IO.puts("=========================")

    # Generate a random filename
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    filename = "compile_info_#{random_suffix}.ex"
    
    # Prepare content to save
    content = """
    # Compile-time information saved from #{compile_info.module}
    # Generated at: #{compile_info.timestamp}
    
    %{
      module: #{inspect(compile_info.module)},
      file: "#{compile_info.file}",
      line: #{compile_info.line},
      timestamp: ~U[#{DateTime.to_iso8601(compile_info.timestamp)}],
      node: #{inspect(compile_info.node)},
      elixir_version: "#{compile_info.elixir_version}",
      otp_version: "#{compile_info.otp_version}"
    }
    """
    
    # Write to the randomly named file
    File.write!(filename, content)
    IO.puts("Compile-time information saved to: #{filename}")

    # Return nil as the macro's runtime value
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end