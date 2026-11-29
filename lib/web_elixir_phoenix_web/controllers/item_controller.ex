defmodule WebElixirPhoenixWeb.ItemController do
  use WebElixirPhoenixWeb, :controller

  action_fallback WebElixirPhoenixWeb.FallbackController

  def index(conn, _params) do
    json(conn, WebElixirPhoenix.Items.list())
  end

  def create(conn, %{"name" => name}) do
    with {:ok, item} <- WebElixirPhoenix.Items.create(name) do
      conn
      |> put_status(:created)
      |> json(item)
    end
  end

  def create(_conn, _params), do: {:error, {:invalid, "name is required"}}

  def show(conn, %{"id" => id}) do
    with {int, ""} <- Integer.parse(id),
         {:ok, item} <- WebElixirPhoenix.Items.get(int) do
      json(conn, item)
    else
      _ -> {:error, :not_found}
    end
  end
end
