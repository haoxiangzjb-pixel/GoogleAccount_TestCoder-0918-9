defmodule ListUtils do
  @doc """
  Reverses a given list.

  ## Examples

      iex> ListUtils.reverse_list([1, 2, 3])
      [3, 2, 1]

      iex> ListUtils.reverse_list([])
      []

  """
  def reverse_list(list) when is_list(list) do
    Enum.reverse(list)
  end
end
