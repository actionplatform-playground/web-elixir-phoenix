defmodule WebElixirPhoenixWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :web_elixir_phoenix

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:json],
    pass: ["application/json"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug WebElixirPhoenixWeb.Router
end
