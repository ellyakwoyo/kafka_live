defmodule KafkaLiveWeb.PageController do
  use KafkaLiveWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
