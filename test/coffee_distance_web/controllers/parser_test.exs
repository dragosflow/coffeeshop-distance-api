defmodule CooffeeDistanceWeb.ParserTest do
  use ExUnit.Case

  test "parse/1" do
    assert CoffeeDistance.CoffeeShops.Parser.parse("name,x,y\nStarbucks,47.6,-122.4\nCoffee Bean,47.6,-122.5") == [
      %{name: "Starbucks", x: 47.6, y: -122.4},
      %{name: "Coffee Bean", x: 47.6, y: -122.5}
    ]
  end

  test "parse/1 with invalid data" do
    assert CoffeeDistance.CoffeeShops.Parser.parse("name,x,y\nStarbucks,random,-122.4\nCoffee Bean,47.6,random") == []
  end

end
