defmodule CoffeeDistance.HTTPClient do
  @callback get(String.t()) :: {:ok, Req.Response.t()} | {:error, any()}
  @spec get(String.t()) :: {:ok, Req.Response.t()} | {:error, any()}
  def get(url), do: Application.get_env(:coffee_distance, :http_client).get(url)
end
