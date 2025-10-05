defmodule CoffeeDistance.Repo do
  use Ecto.Repo,
    otp_app: :coffee_distance,
    adapter: Ecto.Adapters.Postgres
end
