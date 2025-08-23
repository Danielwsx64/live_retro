defmodule LiveRetroWeb.PageController do
  use LiveRetroWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
