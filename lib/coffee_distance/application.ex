defmodule CoffeeDistance.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      CoffeeDistanceWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:coffee_distance, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: CoffeeDistance.PubSub},
      # Start a worker by calling: CoffeeDistance.Worker.start_link(arg)
      # {CoffeeDistance.Worker, arg},
      # Start to serve requests, typically the last entry
      CoffeeDistanceWeb.Endpoint,
      {CoffeeDistance.CoffeeShops.Cache, []}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: CoffeeDistance.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    CoffeeDistanceWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
