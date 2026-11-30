defmodule WebElixirPhoenixWeb.HealthController do
  use WebElixirPhoenixWeb, :controller

  def show(conn, _params) do
    json(conn, %{
      status: "ok",
      version: Application.spec(:web_elixir_phoenix, :vsn) |> to_string()
    })
  end
end
