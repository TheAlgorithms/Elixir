defmodule Algorithms.Search.BinarySearch do
  @moduledoc """
  Performs a binary search on a sorted list and returns the index of the target element.
  If the target is not found, it returns -1.
  """
  def search(list, target) do
    binary_search(list, target, 0, length(list) - 1)
  end

  defp binary_search(_list, _target, low, high) when low > high do
    -1
  end

  defp binary_search(list, target, low, high) do
    mid = div(low + high, 2)
    current = Enum.at(list, mid)

    cond do
      current == target ->
        mid

      current > target ->
        binary_search(list, target, low, mid - 1)

      current < target ->
        binary_search(list, target, mid + 1, high)
    end
  end
end
