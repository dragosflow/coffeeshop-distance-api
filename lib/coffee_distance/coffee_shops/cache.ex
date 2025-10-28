defmodule CoffeeDistance.CoffeeShops.Cache do
  use GenServer
  @refresh_interval 10 # 10 seconds

  def start_link(_opts), do: GenServer.start_link(__MODULE__, %{}, name: __MODULE__)

  @impl true
  def init(_), do: {:ok, %{data: nil, last_fetched: nil}}

  def get_data, do: GenServer.call(__MODULE__, :get)

  def set_data(data), do: GenServer.cast(__MODULE__, {:set, data})

  def clear_data, do: GenServer.cast(__MODULE__, :clear)

  @impl true
  def handle_call(:get, _from, state) do
    stale? = case state.last_fetched do
      nil -> true
      timestamp -> DateTime.diff(DateTime.utc_now(), timestamp, :second) > @refresh_interval
    end

    if stale? do
      {:reply, nil, state}
    else
      {:reply, state.data, state}
    end
  end

  @impl true
  def handle_cast({:set, data}, _state) do
    {:noreply, %{data: data, last_fetched: DateTime.utc_now()}}
  end

  @impl true
  def handle_cast(:clear, _state) do
    {:noreply, %{data: nil, last_fetched: nil}}
  end

end
