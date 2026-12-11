defmodule Day01 do
  @doc "Turn the raw puzzle text into a list of integers."
  def parse(input) do
    # split into lines, convert each to an integer
    input
    |> String.split()
    |> Enum.map(fn s -> String.to_integer(s) end)
  end

  @doc "Multiply the three most common IDs."
  def part1(input) do
    ids = parse(input)

    ids
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_id, count} -> count end, :desc)
    |> Enum.take(3)
    |> Enum.map(fn {id, _count} -> id end)
    |> Enum.product()
  end
end
