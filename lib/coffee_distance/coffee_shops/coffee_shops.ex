defmodule CoffeeDistance.CoffeeShops do
  alias CoffeeDistance.CoffeeShops.{Cache, Parser, Distance}
  @csv_url "https://static.reasig.ro/interview/coffee_shops_exerceise/coffee_shops.csv"

  @doc """
  Get the closest coffee shops to the given coordinates
  Return a list of maps with the name, x, y, and distance.
  Sort the list by distance.
  Return an empty list if the coordinates are invalid.
  """
  def closest(x, y, limit \\ 3) when is_number(x) and is_number(y) do
    data = Cache.get_data() || fetch_and_cache()
    data
    |> Enum.map(fn shop ->
      d = Distance.between(x, y, shop.x, shop.y)
      Map.put(shop, :distance, Float.round(d, 4))
    end)
    |> Enum.sort_by(& &1.distance)
    |> Enum.take(limit)
  end

  defp fetch_and_cache do
    case Req.get(@csv_url, redirect: true, decode_body: false) do
      {:ok, %Req.Response{status: 200, body: body}} ->
        parsed = Parser.parse(body)
        Cache.set_data(parsed)
        parsed
      _ ->
        []
    end
  end
end
