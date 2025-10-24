defmodule GreetingModule do
  @doc """
  Функция приветствия, которая принимает имя и возвращает приветственное сообщение
  """
  def greet(name) do
    "Привет, #{name}!"
  end

  @doc """
  Функция приветствия без параметров, возвращает стандартное приветствие
  """
  def greet do
    "Привет, мир!"
  end
end

# Пример использования
IO.puts GreetingModule.greet("Пользователь")
IO.puts GreetingModule.greet()