defmodule Adventofcode do
  @moduledoc """
  Documentation for `Adventofcode`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Adventofcode.hello()
      :world

  """
  defmodule Coord do
    defstruct x: 0, y: 0
  end

  @spec parse_file_contents(String) :: [Coord]
  def parse_file_contents(cont_str) when is_bitstring(cont_str) do
    hash_coords =
      cont_str
      |> String.split("\n")
      |> Enum.with_index()
      |> Enum.flat_map(fn {line, line_idx} ->
        Enum.with_index(String.graphemes(line))
        |> Enum.map(fn {char, char_idx} -> {char, {char_idx, line_idx}} end)
      end)
      |> Enum.filter(fn {char, _} -> char == "#" end)
      |> Enum.map(fn {_, {char_idx, line_idx}} -> %Coord{x: char_idx, y: line_idx} end)

    hash_coords
  end

  @spec check_exists_square(MapSet, Coord, Coord) :: boolean()
  def check_exists_square(coords_map, first_coord, second_coord) do
    if first_coord.y != second_coord.y or first_coord.x >= second_coord.x do
      false
    else
      difference = second_coord.x - first_coord.x
      MapSet.member?(coords_map, %Coord{x: first_coord.x, y: first_coord.y + difference}) and
        MapSet.member?(coords_map, %Coord{x: second_coord.x, y: second_coord.y + difference})
    end
  end

  @spec check_exists_square(MapSet, Coord, Coord) :: boolean()
  def check_exists_square(coords_map, first_coord, second_coord, :rotated) do
    if first_coord.x >= second_coord.x do
      false
    else
      difference_x = second_coord.x - first_coord.x
      difference_y = second_coord.y - first_coord.y

      MapSet.member?(coords_map, %Coord{
        x: first_coord.x + difference_y,
        y: first_coord.y - difference_x
      }) and
        MapSet.member?(coords_map, %Coord{
          x: second_coord.x + difference_y,
          y: second_coord.y - difference_x
        }) and difference_y >= 0
    end
  end

  @spec count_squares([Coord]) :: Integer
  def count_squares(coord_list) do
    map_set = MapSet.new(coord_list)
    is_square_array =
      for first <- coord_list,
          second <- coord_list,
          do: check_exists_square(map_set, first, second)

    Enum.count(is_square_array, fn entry -> entry end)
  end

  @spec count_squares([Coord]) :: Integer
  def count_squares(coord_list, :rotated) do
    map_set = MapSet.new(coord_list)
    is_square_array =
      for first <- coord_list,
          second <- coord_list,
          do: check_exists_square(map_set, first, second, :rotated)
    Enum.count(is_square_array, fn entry -> entry end)
  end

  def solution(contents) do
    contents |> parse_file_contents() |> count_squares()
  end

  def solution(contents, :rotated) do
    contents |> parse_file_contents() |> count_squares(:rotated)
  end

  def start(_a, _b) do
    {:ok, contents} = File.read("input.txt")
    IO.puts(solution(contents))
    IO.puts(solution(contents, :rotated))
    # Shutup error
    children = []
    Supervisor.start_link(children, strategy: :one_for_one)
  end
end
