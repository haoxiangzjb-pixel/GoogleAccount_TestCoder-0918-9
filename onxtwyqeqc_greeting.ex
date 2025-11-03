defmodule Greeting do
  @moduledoc """
  A module that provides greeting functionality.
  """

  @doc """
  Returns a greeting message.
  """
  def hello(name \\ "World") do
    "Hello, #{name}!"
  end

  @doc """
  Returns a goodbye message.
  """
  def goodbye(name \\ "World") do
    "Goodbye, #{name}!"
  end
end