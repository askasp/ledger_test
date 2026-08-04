defmodule LedgerTestWeb.TaskDetailComponent do
  use LedgerTestWeb, :html

  attr :task, :map, required: true

  def task_detail(assigns) do
    ~H"""
    <div class="flex flex-col h-full bg-surface">
      <div class="px-6 py-4 flex items-center gap-8 border-b border-base-border">
        <button
          class="mono text-11px text-base-faint cursor-pointer px-2 py-1 hover:text-base-content hover:bg-surface-raised rounded-3px transition-colors"
          phx-click="close_detail"
        >
          ✕ close
        </button>
        <span class="text-base-content font-500 text-13.5px flex-1">{@task.title}</span>

        <span class={[
          "mono text-11px font-500",
          (not @task.done and not @task.overdue and @task.due_text in ["today", "done 08:12"]) &&
            "text-accent",
          @task.overdue && "text-danger"
        ]}>
          {@task.due_text}
        </span>
      </div>

      <div class="grid grid-cols-[60px_1fr] gap-y-3 gap-x-12 px-6 py-4 border-b border-base-border">
        <span class="mono text-10.5px text-base-faint uppercase tracking-wide font-500">priority</span>
        <div class="flex items-center gap-3">
          <span class={[
            "w-8px h-8px rounded-full flex-shrink-0",
            @task.priority == :p1 && "bg-danger",
            @task.priority == :p2 && "bg-accent",
            @task.priority == :p3 && "bg-p3",
            true && "bg-dot-none"
          ]}></span>
          <span class="font-400 text-13px text-base-content">
            <span>{priority_label(@task.priority)}</span>
          </span>
        </div>

        <span class="mono text-10.5px text-base-faint uppercase tracking-wide font-500">status</span>
        <div class="flex items-center gap-3">
          <span class={[
            "w-8px h-8px rounded-full flex-shrink-0",
            @task.status == :done && "bg-success",
            @task.status == :in_progress && "bg-accent",
            @task.status == :backlog && "bg-p3"
          ]}></span>
          <span class="font-400 text-13px text-base-content">
            <span>{status_label(@task.status)}</span>
          </span>
        </div>

        <span class="mono text-10.5px text-base-faint uppercase tracking-wide font-500">tags</span>
        <div class="flex flex-wrap gap-2">
          <%= if @task.tags && length(@task.tags) > 0 do %>
            <%= for tag <- @task.tags do %>
              <span class="mono text-10px text-base-muted px-3 py-1 rounded-3px border-1px border-base-faint">
                {tag}
              </span>
            <% end %>
          <% else %>
            <span class="text-base-faint italic text-13px">No tags</span>
          <% end %>
        </div>
      </div>

      <div class="flex-1 px-6 py-4 overflow-y-auto bg-surface">
        <div class="mono text-10.5px text-base-faint uppercase tracking-wide mb-2 font-500">
          notes
        </div>
        <div class="prose prose-invert max-w-none">
          <p class="text-14px text-base-content leading-relaxed whitespace-pre-wrap">
            {if @task.notes && @task.notes != "",
              do: {@task.notes},
              else: "<span class=\"text-base-faint italic\">No notes</span>"}
          </p>
        </div>
      </div>

      <div class="px-6 py-4 flex items-center gap-8 border-t border-base-border bg-surface">
        <button
          class={[
            "font-500 text-12px px-5 py-3 rounded-3px transition-colors",
            not @task.done && "bg-accent text-accent-fg hover:bg-accent-light",
            @task.done && "border-1px border-base-border text-base-muted hover:bg-surface-raised"
          ]}
          phx-click="toggle_done"
          phx-click-value={@task.id}
        >
          {if @task.done, do: "Mark as in progress", else: "Mark as done"}
        </button>
        <button class="font-500 text-12px px-5 py-3 rounded-3px border-1px border-base-border text-base-muted hover:bg-surface-raised hover:border-base-faint transition-colors">
          Snooze +1d
        </button>
      </div>
    </div>
    """
  end

  defp priority_label(nil), do: "No priority"
  defp priority_label(:p1), do: "P1 - High"
  defp priority_label(:p2), do: "P2 - Medium"
  defp priority_label(:p3), do: "P3 - Low"

  defp status_label(:done), do: "Done"
  defp status_label(:in_progress), do: "In Progress"
  defp status_label(_), do: "Backlog"
end
