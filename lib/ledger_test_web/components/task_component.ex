defmodule LedgerTestWeb.TaskComponent do
  use LedgerTestWeb, :html

  attr :task, :map, required: true
  attr :selected, :boolean, required: true

  def task_row(assigns) do
    ~H"""
    <div
      class={[
        "px-6 py-3 flex items-center gap-12 cursor-pointer transition-colors hover:bg-surface-raised",
        @selected && "bg-surface-raised"
      ]}
      phx-click="select_task"
      phx-click-value={@task.id}
    >
      <!-- Checkbox -->
      <button
        class="w-14px h-14px border-1.5 rounded-full flex items-center justify-center flex-shrink-0 border-base-border transition-colors"
        phx-click="toggle_done"
        phx-click-value={@task.id}
        style={
          if @task.done,
            do: "background-color: var(--success); border-color: var(--success)",
            else: "border-color: var(--border-strong)"
        }
      >
        {@task.done && "<.icon name=\"hero-check\" class=\"w-8px h-8px text-accent-fg\" />"}
      </button>

      <!-- Title with inline tags -->
      <div class="flex-1 min-w-0">
        <span class="font-400 text-13px text-base-content leading-tight block">
          {@task.title}
        </span>
        <%= if @task.done do %>
          <span class="text-base-faint line-through block">
            {@task.title}
          </span>
        <% end %>

        <%= if @task.tags && length(@task.tags) > 0 do %>
          <span class="block mt-0.5">
            <span class="text-base-faint text-11px mono-500">
              {Enum.join(@task.tags, ", ")}
            </span>
          </span>
        <% end %>
      </div>

      <!-- Priority dot -->
      <span class={[
        "w-8px h-8px rounded-full flex-shrink-0",
        @task.priority == :p1 && "bg-danger",
        @task.priority == :p2 && "bg-accent",
        @task.priority == :p3 && "bg-p3",
        true && "bg-dot-none"
      ]}></span>

      <!-- Task ID -->
      <span class="mono text-11px text-base-faint whitespace-nowrap">
        ##{@task.id}
      </span>
    </div>
    """
  end
end
