defmodule LedgerTest.Repo do
  use Ecto.Repo,
    otp_app: :ledger_test,
    adapter: Ecto.Adapters.Postgres
end
