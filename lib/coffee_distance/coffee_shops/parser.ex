defmodule CoffeeDistance.CoffeeShops.Parser do
  alias NimbleCSV.RFC4180, as: CSV

  @doc """
  Parse the CSV string and return a list of maps.
  Drop the header row and filter out invalid rows.
  Convert the x and y values to floats.
  Return an empty list if the CSV string is invalid.
  """
  def parse(csv_string) when is_binary(csv_string) do
    csv_string
    |> CSV.parse_string(skip_headers: false)
    |> drop_header()
    |> Enum.filter(&valid_row?/1)
    |> Enum.map(fn [name, x_str, y_str] ->
      %{name: String.trim(name), x: String.to_float(x_str), y: String.to_float(y_str)}
    end)
  rescue
    _ -> []
  end

  defp drop_header([[h1, h2, h3] | rest]) do
    header? =
      String.downcase(h1) =~ "name" and
      String.downcase(h2) == "x" and
      String.downcase(h3) == "y"

    if header?, do: rest, else: [[h1, h2, h3] | rest]
  end

  defp drop_header(rows), do: rows

  defp valid_row?([name, x, y]) do
    name != "" and valid_float?(x) and valid_float?(y)
  end
  defp valid_row?(_), do: false

  defp valid_float?(val), do: match?({_, ""}, Float.parse(val))
end
