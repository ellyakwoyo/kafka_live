defmodule KafkaLive.KafkaProducer do
  def publish(topic, _partition, key, message) do
    :brod.produce_sync(:kafka_client, topic, :hash, key, message)
  end
end
