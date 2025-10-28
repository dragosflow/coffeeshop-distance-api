defmodule CoffeeDistanceWeb.ErrorJSONTest do
  use ExUnit.Case

  test "renders 404" do
    assert CoffeeDistanceWeb.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert CoffeeDistanceWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
