defmodule Algorithms.DynamicProgramming.BestTimeToBuyStockTest do
  alias Algorithms.DynamicProgramming.BestTimeToBuyStock

  use ExUnit.Case

  describe "max_profit/1 - example test cases" do
    test "max_profit 1" do
      assert BestTimeToBuyStock.max_profit([7, 1, 5, 3, 6, 4]) == 5
    end

    test "max_profit 2" do
      assert BestTimeToBuyStock.max_profit([7, 6, 4, 3, 1]) == 0
    end
  end
end
