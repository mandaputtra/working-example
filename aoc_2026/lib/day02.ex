defmodule Day02 do
  @doc "Turn the program text into a list of color letters, e.g. \"ob\\n\" -> [\"o\", \"b\"]."
  def parse(input) do
    input
    |> String.trim()
    |> String.graphemes()
  end

  @colors %{
    "r" => 0,
    "o" => 1,
    "y" => 2,
    "g" => 3,
    "b" => 4,
    "v" => 5
  }
  @doc "Distance from the waypoint at index `from` to the next waypoint of `color`."
  def step(from, color) do
    target = @colors[color]
    d = Integer.mod(target - from, 6)

    if d == 0 do
      6
    else
      d
    end
  end

  @doc "Total distance the robot travels running the program."
  def part1(input) do
    {_pos, total} =
      input
      |> parse()
      |> Enum.reduce({0, 0}, fn color, {pos, total} ->
        {@colors[color], step(pos, color) + total}
      end)

    total
  end

  @doc "Total distance when the robot always takes the instruction that moves it furthest."
  def part2(input) do
    letters = parse(input)
    counts = Enum.frequencies(letters)

    {_pos, _counts, total} =
      Enum.reduce(letters, {0, counts, 0}, fn _letter, {pos, counts, total} ->
        best =
          counts
          |> Enum.filter(fn {_color, n} -> n > 0 end)
          |> Enum.max_by(fn {color, _n} -> step(pos, color) end)
          |> elem(0)

        {@colors[best], Map.update!(counts, best, fn n -> n - 1 end), step(pos, best) + total}
      end)

    total
  end
end
