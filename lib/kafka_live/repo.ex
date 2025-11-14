defmodule KafkaLive.Repo do
  use Ecto.Repo,
    otp_app: :kafka_live,
    adapter: Ecto.Adapters.Postgres
end
