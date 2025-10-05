defmodule CoffeeDistanceWeb.DistanceController do
  use CoffeeDistanceWeb, :controller
  alias CoffeeDistance.CoffeeShops

  @doc """
  GET /api/closest?x=47.6&y=-122.4
  Return the closest coffee shops , ordered by distance,
  to the given coordinates,
  a list of maps with the name, x, y, and distance.
  """
  def closest(conn, %{"x" => x_str, "y" => y_str}) do
    with {:ok, x} <- parse_float(x_str),
         {:ok, y} <- parse_float(y_str) do
      json(conn, CoffeeShops.closest(x, y))
    else
      _ -> conn |> put_status(:bad_request) |> json(%{error: "Invalid coordinates"})
    end
  end

  defp parse_float(val) when is_binary(val) do
    case Float.parse(val) do
      {n, ""} -> {:ok, n}
      _ -> :error
    end
  end
  defp parse_float(_), do: :error
end
