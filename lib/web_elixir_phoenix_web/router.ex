defmodule WebElixirPhoenixWeb.Router do
  use WebElixirPhoenixWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  get "/health", WebElixirPhoenixWeb.HealthController, :show

  scope "/api/v1", WebElixirPhoenixWeb do
    pipe_through :api

    get "/items", ItemController, :index
    post "/items", ItemController, :create
    get "/items/:id", ItemController, :show
  end
end
