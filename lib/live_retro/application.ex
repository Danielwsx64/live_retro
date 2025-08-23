defmodule LiveRetro.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LiveRetroWeb.Telemetry,
      LiveRetro.Repo,
      {DNSCluster, query: Application.get_env(:live_retro, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: LiveRetro.PubSub},
      # Start a worker by calling: LiveRetro.Worker.start_link(arg)
      # {LiveRetro.Worker, arg},
      # Start to serve requests, typically the last entry
      LiveRetroWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: LiveRetro.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LiveRetroWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
