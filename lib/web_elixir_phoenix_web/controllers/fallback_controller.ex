defmodule WebElixirPhoenixWeb.FallbackController do
  use WebElixirPhoenixWeb, :controller

  def call(conn, {:error, :not_found}) do
    conn
    |> put_status(:not_found)
    |> json(%{error: "item not found"})
  end

  def call(conn, {:error, {:invalid, reason}}) do
    conn
    |> put_status(:unprocessable_entity)
    |> json(%{error: reason})
  end
end
