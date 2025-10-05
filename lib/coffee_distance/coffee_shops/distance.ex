defmodule CoffeeDistance.CoffeeShops.Distance do
  @doc """
  Calculate the distance between two points using the Pythagorean theorem.
  Return the distance as a float.
  """
  def between(x1, y1, x2, y2) do
    :math.sqrt(:math.pow(x1 - x2, 2) + :math.pow(y1 - y2, 2))
  end
end
