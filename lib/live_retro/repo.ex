defmodule LiveRetro.Repo do
  use Ecto.Repo,
    otp_app: :live_retro,
    adapter: Ecto.Adapters.Postgres
end
