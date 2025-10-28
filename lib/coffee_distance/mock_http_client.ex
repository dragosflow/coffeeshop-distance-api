defmodule CoffeeDistance.HTTPClient.Mock do
  @behaviour CoffeeDistance.HTTPClient

  @impl true
  def get(_url) do
    case Process.get(:coffee_distance_mock_http_client) do
      nil ->
        {:ok, %Req.Response{status: 200, body: "name,x,y\nStarbucks Seattle,47.5809,-122.3160\nStarbucks SF,37.5209,-122.3340\nStarbucks Moscow,55.752047,37.595242\nStarbucks Seattle2,47.5869,-122.3368\nStarbucks Rio De Janeiro,-22.923489,-43.234418\nStarbucks Sydney,-33.871843,151.206767"}}
      :error_404 ->
        {:ok, %Req.Response{status: 404, body: "Not Found"}}
    end
  end
end
