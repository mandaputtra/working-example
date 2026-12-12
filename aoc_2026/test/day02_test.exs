defmodule Day02Test do
  use ExUnit.Case

  test "parse" do
    assert Day02.parse("obbvb\n") == ["o", "b", "b", "v", "b"]
  end

  test "step" do
    # waypoints: r=0 o=1 y=2 g=3 b=4 v=5, then repeat
    assert Day02.step(0, "o") == 1
    assert Day02.step(1, "b") == 3
    # same color: a full lap
    assert Day02.step(4, "b") == 6
    # wraps past the end of the cycle
    assert Day02.step(5, "b") == 5
  end

  test "part 1 examples" do
    assert Day02.part1("obbvb") == 16
    assert Day02.part1("roygbv") == 11
    assert Day02.part1("vbgyor") == 30
    assert Day02.part1("vvvvvv") == 35
  end

  # Fails until you paste your accepted answer here.
  test "part 1 real input" do
    input = File.read!("inputs/day02.txt")
    assert Day02.part1(input) == 3600
  end

  test "part 2 examples" do
    assert Day02.part2("rybryb") == 32
    assert Day02.part2("vrvbvg") == 33
    assert Day02.part2("groovyyoyo") == 55
    assert Day02.part2("roygbvroygbvroygbv") == 103
  end

  # Fails until you paste your accepted answer here.
  test "part 2 real input" do
    input = File.read!("inputs/day02.txt")
    assert Day02.part2(input) == 5911
  end
end
