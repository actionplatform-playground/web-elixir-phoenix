import Config

config :web_elixir_phoenix, WebElixirPhoenixWeb.Endpoint,
  adapter: Bandit.PhoenixAdapter,
  render_errors: [formats: [json: WebElixirPhoenixWeb.ErrorJSON], layout: false]

config :phoenix, :json_library, Jason

config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

import_config "#{config_env()}.exs"
