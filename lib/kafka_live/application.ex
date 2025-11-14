defmodule KafkaLive.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    # :ok = :brod.start_client([{"localhost", 9092}], :kafka_client, [])

    children = [
      KafkaLiveWeb.Telemetry,
      KafkaLive.Repo,
      {DNSCluster, query: Application.get_env(:kafka_live, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: KafkaLive.PubSub},
      # Start a worker by calling: KafkaLive.Worker.start_link(arg)
      # {KafkaLive.Worker, arg},
      # Start to serve requests, typically the last entry
      KafkaLiveWeb.Endpoint,
      {KafkaLive.KafkaConsumer, {"quickstart-events", 0}}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: KafkaLive.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    KafkaLiveWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
