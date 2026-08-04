defmodule LedgerTestWeb.PageController do
  use LedgerTestWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
