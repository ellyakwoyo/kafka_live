defmodule KafkaLiveWeb.MessageLive do
  use KafkaLiveWeb, :live_view


  def mount(_params, _session, socket) do
    if connected?(socket), do: Phoenix.PubSub.subscribe(KafkaLive.PubSub, "kafka:messages")
    {:ok, assign(socket, :messages, [])}
  end

  def handle_info({:new_message, msg}, socket) do
    dbg(msg)
    {:noreply, update(socket, :messages, fn msgs -> [msg | msgs] end)}
  end

  def render(assigns) do
    ~H"""
    <div class="p-4">
      <h2 class="text-xl font-bold mb-2">Live Kafka Messages</h2>
      <ul>
        <%= for msg <- @messages do %>
          <li>{msg.value}</li>
        <% end %>
      </ul>
    </div>
    """
  end
end
