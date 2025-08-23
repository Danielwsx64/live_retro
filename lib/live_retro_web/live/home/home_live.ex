defmodule LiveRetroWeb.Home.HomeLive do
  use LiveRetroWeb, :live_view

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash} current_scope={@current_scope}>
      <div :for={i <- 1..100}>
        Daniel {i}
      </div>
    </Layouts.app>
    """
  end
end
