defmodule LedgerTestWeb.PageControllerTest do
  use LedgerTestWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Tafel"
  end
end
