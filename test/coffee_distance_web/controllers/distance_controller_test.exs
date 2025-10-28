defmodule CoffeeDistanceWeb.DistanceControllerTest do
  use CoffeeDistanceWeb.ConnCase

  setup do
    CoffeeDistance.CoffeeShops.Cache.clear_data()
    :ok
  end

  describe "GET /api/closest" do
    test "returns the closest coffee shops", %{conn: conn} do
      conn = get(conn, "/api/closest?x=47.6&y=-122.4")
      assert json_response(conn, 200) == [
      %{
        "distance" => 0.0645,
        "name" => "Starbucks Seattle2",
        "x" => 47.5869,
        "y" => -122.3368
      },
      %{
        "distance" => 0.0861,
        "name" => "Starbucks Seattle",
        "x" => 47.5809,
        "y" => -122.316
      },
      %{
        "distance" => 10.0793,
        "name" => "Starbucks SF",
        "x" => 37.5209,
        "y" => -122.334
      }
      ]
    end

    test "returns a 404 if the CSV is not found", %{conn: conn} do
      Process.put(:coffee_distance_mock_http_client, :error_404)
      conn = get(conn, "/api/closest?x=47.6&y=-122.4")
      assert json_response(conn, 200) == []
    end
  end
end
