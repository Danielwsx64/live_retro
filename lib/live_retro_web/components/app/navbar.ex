defmodule LiveRetroWeb.Components.App.Navbar do
  use LiveRetroWeb, :html

  attr :current_scope, :map, default: nil

  alias LiveRetroWeb.Components.ThemeSelect

  def navbar(assigns) do
    ~H"""
    <div :if={@current_scope} class="navbar bg-base-300 sticky top-0 shadow-md px-4 sm:px-6 lg:px-8">
      <div class="flex-1">
        <.link navigate="/" class="btn btn-ghost text-xl">LiveRetro</.link>
      </div>
      <div class="flex-none">
        <div class="dropdown dropdown-bottom dropdown-end">
          <div tabindex="0" role="button" class="btn btn-ghost btn-circle avatar avatar-placeholder">
            <div class="bg-neutral text-neutral-content w-12 rounded-full">
              <span class="text-xl">AI</span>
            </div>
          </div>

          <div tabindex="0" class="dropdown-content bg-base-200 rounded-box z-1 w-52 p-2 shadow-sm">
            <div class="mt-2 mb-4 px-8"><ThemeSelect.theme_toggle /></div>

            <ul tabindex="0" class="menu w-full">
              <li>
                <.link navigate={~p"/users/settings"}>
                  <.icon name="hero-cog-8-tooth" class="ml-1 size-3" /> Settings
                </.link>
              </li>

              <li>
                <.link href={~p"/users/log-out"} method="delete">
                  <.icon name="hero-arrow-left-end-on-rectangle" class="ml-1 size-3" /> Log out
                </.link>
              </li>
            </ul>

            <div class="text-xs text-base-content/80 text-left pl-6 py-4 w-full">
              {@current_scope.user.email}
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end
end
