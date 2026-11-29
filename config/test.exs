import Config

config :web_elixir_phoenix, WebElixirPhoenixWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: String.duplicate("test-only-secret-", 8),
  server: false

config :logger, level: :warning
