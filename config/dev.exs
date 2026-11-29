import Config

config :web_elixir_phoenix, WebElixirPhoenixWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 8000],
  debug_errors: true,
  secret_key_base: String.duplicate("dev-only-secret-", 8)

config :phoenix, :stacktrace_depth, 20
