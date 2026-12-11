defmodule Day01Test do
  use ExUnit.Case

  @example """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  test "parse" do
    assert Day01.parse("1\n22\n333\n") == [1, 22, 333]
  end

  test "part 1 example" do
    assert Day01.part1(@example) == 186_276
  end

  # Fails until you paste your accepted answer here.
  # The failure message shows your result as `left:`. Submit that number,
  # then replace :todo with it so the test locks the answer in.
  test "part 1 real input" do
    input = File.read!("inputs/day01.txt")
    assert Day01.part1(input) == 558_775_350
  end
end
