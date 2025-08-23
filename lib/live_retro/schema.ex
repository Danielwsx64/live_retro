defmodule LiveRetro.Schema do
  defmacro __using__(_opts) do
    quote do
      use Ecto.Schema

      import Ecto.Changeset

      alias Uniq.UUID

      @primary_key {:id, UUID, version: 7, autogenerate: true}
      @foreign_key_type UUID

      @timestamps_opts [type: :utc_datetime_usec]
    end
  end
end
