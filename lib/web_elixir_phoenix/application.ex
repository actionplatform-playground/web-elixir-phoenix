defmodule WebElixirPhoenix.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      WebElixirPhoenix.Items,
      WebElixirPhoenixWeb.Endpoint
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: WebElixirPhoenix.Supervisor)
  end
end
