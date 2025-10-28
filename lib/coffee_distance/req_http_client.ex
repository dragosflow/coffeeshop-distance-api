defmodule CoffeeDistance.HTTPClient.Req do
  @behaviour CoffeeDistance.HTTPClient

  @impl true
  def get(url) do
    Req.get(url, redirect: true, decode_body: false)
  end
end
