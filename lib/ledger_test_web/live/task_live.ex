defmodule LedgerTestWeb.TaskLive do
  use LedgerTestWeb, :live_view

  @translations %{
    "de" => %{
      "board" => "Board",
      "date_by_assignee" => "fr 31 jul · nach Auftragnehmer",
      "in_progress" => "IN BEARBEITUNG",
      "up_next" => "ALS NÄCHSTES · NACH TERMIN",
      "back" => "← zurück",
      "new_task" => "Neue Aufgabe",
      "close" => "✕ schließen",
      "save" => "Speichern",
      "create" => "Erstellen",
      "untitled" => "Ohne Titel",
      "write_markdown" => "Schreiben Sie mit Markdown oder verwenden Sie die Symbolleiste..."
    },
    "fr" => %{
      "board" => "Tableau",
      "date_by_assignee" => "ven 31 juil · par attribué",
      "in_progress" => "EN COURS",
      "up_next" => "ENSUITE · PAR DATE",
      "back" => "← retour",
      "new_task" => "Nouvelle tâche",
      "close" => "✕ fermer",
      "save" => "Enregistrer",
      "create" => "Créer",
      "untitled" => "Sans titre",
      "write_markdown" => "Commencez à écrire avec markdown, ou utilisez la barre d'outils..."
    },
    "ht" => %{
      "board" => "Tabel",
      "date_by_assignee" => "v 31 jiyè · pa atribué",
      "in_progress" => "AN PROGRES",
      "up_next" => "APREKI · PAR DAT",
      "back" => "← tounen",
      "new_task" => "Tâch enfye",
      "close" => "✕ fèmen",
      "save" => "Enrejistre",
      "create" => "Kreye",
      "untitled" => "Sans tit",
      "write_markdown" => "Kòmanse ekri ak markdown, oswa itilize bar outil yo..."
    }
  }

  defp t(key) do
    language = Map.get(@translations, @language, "fr")
    Map.get(Map.get(@translations, language, %{}), key, key)
  end

  def mount(_params, _session, socket) do
    tasks = generate_mock_tasks()

    socket =
      socket
      |> Phoenix.Component.assign(:tasks, tasks)
      |> Phoenix.Component.assign(:selected_task, nil)
      |> Phoenix.Component.assign(:mobile_editor_open, false)
      |> Phoenix.Component.assign(:language, "de")
      |> stream(:tasks, tasks)

    {:ok, socket}
  end

  def handle_event("select_task", %{"id" => id}, socket) do
    tasks = socket.assigns.streams[:tasks] || []
    task = Enum.find(tasks, &(Map.get(&1, :id) == String.to_integer(id)))

    socket =
      socket
      |> Phoenix.Component.assign(:selected_task, task)
      |> Phoenix.Component.assign(:mobile_editor_open, true)

    {:noreply, socket}
  end

  def handle_event("close_detail", _, socket) do
    socket =
      socket
      |> Phoenix.Component.assign(:selected_task, nil)

    {:noreply, socket}
  end

  def handle_event("toggle_mobile_menu", _, socket) do
    open = !socket.assigns.mobile_editor_open
    socket = Phoenix.Component.assign(socket, :mobile_editor_open, open)
    {:noreply, socket}
  end

  def handle_event("toggle_done", %{"id" => id}, socket) do
    tasks = socket.assigns.streams[:tasks] || []
    task = Enum.find(tasks, &(Map.get(&1, :id) == String.to_integer(id)))

    updated_task = %{
      task
      | done: not task.done,
        status: if(not task.done, do: :in_progress, else: :done)
    }

    socket =
      socket
      |> stream(:tasks, [updated_task], reset: true)

    {:noreply, socket}
  end

  def handle_event("filter_by_tag", %{"tag" => tag}, socket) do
    tasks = socket.assigns.streams[:tasks] || []
    filtered = if tag == "all", do: tasks, else: Enum.filter(tasks, &(tag in &1.tags))

    socket =
      socket
      |> Phoenix.Component.assign(:current_filter, tag)
      |> stream(:tasks, filtered, reset: true)

    {:noreply, socket}
  end

  def handle_event("focus_editor", _, socket) do
    {:noreply, socket}
  end

  def handle_event("save_task", %{"task" => task_params}, socket) do
    tasks = socket.assigns.streams[:tasks] || []
    task = Map.merge(Enum.at(tasks, 0) || hd(tasks), task_params)

    socket =
      socket
      |> stream(:tasks, [task], reset: true)
      |> Phoenix.Component.assign(:selected_task, task)

    {:noreply, socket}
  end

  def render(assigns) do
    users = [
      %{
        id: "halvor",
        name: "Halvor",
        initials: "HS",
        open_count: 5,
        agent: false,
        avatar_style: "background-color: #2c3350; color: #a9b6e8;",
        in_progress: [
          %{
            id: 420,
            title: "Review lab-import PR before standup",
            priority: :p1,
            tags: ["#amino-app"],
            due_text: "+1 today",
            overdue: false,
            notes: ""
          }
        ],
        up_next: [
          %{
            id: 421,
            title: "Book dentist",
            priority: nil,
            tags: ["#personal"],
            due_text: "over 3d",
            overdue: true,
            notes: ""
          },
          %{
            id: 422,
            title: "Draft Q3 roadmap notes",
            priority: :p3,
            tags: ["#amino-app"],
            due_text: "tmrw",
            overdue: false,
            notes: ""
          },
          %{
            id: 423,
            title: "Upgrade Postgres on staging",
            priority: nil,
            tags: ["#infra"],
            due_text: "mon",
            overdue: false,
            notes: ""
          },
          %{
            id: 424,
            title: "Read Phoenix LiveView 11 changelog",
            priority: nil,
            tags: ["#personal"],
            due_text: "someday",
            overdue: false,
            notes: ""
          }
        ]
      },
      %{
        id: "mari",
        name: "Mari",
        initials: "MK",
        open_count: 3,
        agent: false,
        avatar_style: "background-color: #2a4437; color: #9ad4b3;",
        in_progress: [
          %{
            id: 425,
            title: "Write migration for task labels",
            priority: :p2,
            tags: ["#amino-app"],
            due_text: "+2 today",
            overdue: false,
            notes: ""
          }
        ],
        up_next: [
          %{
            id: 426,
            title: "Sketch wearables sync retry logic",
            priority: :p2,
            tags: ["#amino-app"],
            due_text: "tmrw",
            overdue: false,
            notes: ""
          },
          %{
            id: 427,
            title: "Clean up old feature flags",
            priority: :p3,
            tags: ["#amino-app"],
            due_text: "someday",
            overdue: false,
            notes: ""
          }
        ]
      },
      %{
        id: "jonas",
        name: "Jonas",
        initials: "JT",
        open_count: 3,
        agent: false,
        avatar_style: "background-color: #3d2c2c; color: #c9a9a9;",
        in_progress: [
          %{
            id: 428,
            title: "Fix iOS safe-area on results view",
            priority: :p1,
            tags: ["#amino-app"],
            due_text: "+1 today",
            overdue: false,
            notes: ""
          }
        ],
        up_next: [
          %{
            id: 429,
            title: "Onboarding flow copy pass",
            priority: :p2,
            tags: ["#amino-app"],
            due_text: "tue",
            overdue: false,
            notes: ""
          },
          %{
            id: 430,
            title: "Renew domain amino.dev",
            priority: :p3,
            tags: ["#infra"],
            due_text: "wed",
            overdue: false,
            notes: ""
          }
        ]
      },
      %{
        id: "claude",
        name: "Claude",
        initials: "AI",
        open_count: 3,
        agent: true,
        avatar_style: "background-color: #4a3f28; color: #e3b35f;",
        in_progress: [
          %{
            id: 431,
            title: "Rotate staging DB credentials",
            priority: :p2,
            tags: ["#infra"],
            due_text: "+2 today",
            overdue: false,
            notes: ""
          }
        ],
        up_next: [
          %{
            id: 432,
            title: "Spike: streaming CSV export",
            priority: nil,
            tags: ["#amino-app"],
            due_text: "+1 sun",
            overdue: false,
            notes: ""
          },
          %{
            id: 433,
            title: "Set up uptime alerts for lab API",
            priority: :p2,
            tags: ["#infra"],
            due_text: "someday",
            overdue: false,
            notes: ""
          }
        ]
      }
    ]

    assigns = Phoenix.Component.assign(assigns, :users, users)

    ~H"""
    <div class="absolute top-4 right-20 z-50">
      <button
        class="mono text-11px text-base-faint hover:text-base-content transition-colors px-4 py-2 rounded-lg bg-base-200 hover:bg-base-300"
        phx-click="change_language"
        phx-click-value="fr"
      >
        FR
      </button>
      <button
        class="mono text-11px text-base-faint hover:text-base-content transition-colors px-4 py-2 rounded-lg bg-base-200 hover:bg-base-300 ml-2"
        phx-click="change_language"
        phx-click-value="ht"
      >
        HT
      </button>
      <button
        class="mono text-11px text-base-faint hover:text-base-content transition-colors px-4 py-2 rounded-lg bg-base-200 hover:bg-base-300 ml-2"
        phx-click="change_language"
        phx-click-value="de"
      >
        DE
      </button>
    </div>
    <div class="absolute top-4 right-20 z-50">
      <button
        class="mono text-11px text-base-faint hover:text-base-content transition-colors px-4 py-2 rounded-lg bg-base-200 hover:bg-base-300"
        phx-click="change_language"
        phx-click-value="fr"
      >
        FR
      </button>
      <button
        class="mono text-11px text-base-faint hover:text-base-content transition-colors px-4 py-2 rounded-lg bg-base-200 hover:bg-base-300 ml-2"
        phx-click="change_language"
        phx-click-value="ht"
      >
        HT
      </button>
      <button
        class="mono text-11px text-base-faint hover:text-base-content transition-colors px-4 py-2 rounded-lg bg-base-200 hover:bg-base-300 ml-2"
        phx-click="change_language"
        phx-click-value="de"
      >
        DE
      </button>
    </div>
    <div class="absolute top-4 right-4 z-50">
      <Layouts.theme_toggle />
    </div>
    <div id="board-view" class="flex h-screen bg-bg">
      <!-- Left: Board view -->
      <div class={[
        "flex flex-col border-r border-base-border w-1/2 md:w-1/2",
        @mobile_editor_open && "w-full md:w-1/2"
      ]}>
        <div class="flex items-center justify-between px-20 py-4 border-b border-base-border bg-bg">
          <div class="flex items-baseline gap-20">
            <h1 class="font-600 text-17px text-base-content"><%= t(:board) %></h1>
            <span class="mono text-12px text-base-faint">
              <%= t(:date_by_assignee) %>
            </span>
          </div>
          <div class="flex gap-8">
            <%= for user <- @users do %>
              <div class="flex items-center gap-3 px-6 py-4 rounded-full border-1px border-base-border">
                <div
                  class="w-16px h-16px rounded-full flex items-center justify-center text-10px font-500"
                  style={user.avatar_style}
                >
                  {user.initials}
                </div>
                <span class="text-13.5px font-500 text-base-content">{user.name}</span>
                <%= if user.agent do %>
                  <span class="text-10.5px mono text-accent border-1px border-accent px-2 py-1 rounded-3px">AGENT</span>
                <% end %>
              </div>
            <% end %>
          </div>
        </div>

        <div class="flex-1 flex gap-20 overflow-x-auto px-20 py-20 bg-bg">
          <%= for user <- @users do %>
            <div class="flex-1 min-w-[280px] max-w-[380px]">
              <div class="flex items-center justify-between mb-8">
                <div class="flex items-center gap-4">
                  <div
                    class="w-26px h-26px rounded-full flex items-center justify-center text-10.5px font-500"
                    style={user.avatar_style}
                  >
                    {user.initials}
                  </div>
                  <span class="text-13.5px font-500 text-base-content">{user.name}</span>
                </div>
                <span class="mono text-12px text-accent font-500">{user.open_count} open</span>
              </div>

              <div class="text-accent text-10.5px mono font-500 uppercase tracking-wide mb-8">
                <%= t(:in_progress) %>
              </div>
              <%= for task <- user.in_progress do %>
                <button
                  class="w-full text-left bg-surface-raised border-1px border-base-border rounded-4px p-12 mb-12 hover:border-base-faint transition-colors"
                  phx-click="select_task"
                  phx-click-value={task.id}
                >
                  <div class="flex items-center gap-3 mb-6">
                    <div class="w-8px h-8px rounded-full bg-accent"></div>
                    <span class="font-400 text-13.5px text-base-content">{task.title}</span>
                  </div>
                  <div class="flex justify-between items-center">
                    <div class="flex items-center gap-2">
              <div class={[
                "w-4px h-4px rounded-full",
                task.priority == :p1 && "bg-danger",
                task.priority == :p2 && "bg-accent",
                task.priority == :p3 && "bg-p3",
                !task.priority && "bg-dot-none"
              ]}>
              </div>
              <span class="mono text-11px text-base-faint">{Enum.join(task.tags, ", ")}</span>
            </div>
            <span class="mono text-11px text-accent font-500">{task.due_text}</span>
          </div>
        </button>
      <% end %>

      <%= if length(user.up_next) > 0 do %>
        <div class="mono text-10.5px text-base-faint font-500 uppercase tracking-wide mb-8">
          <%= t(:up_next) %>
        </div>
                <div class="flex flex-col gap-4">
                  <%= for task <- user.up_next do %>
                    <button
                      class="w-full text-left bg-surface border-1px border-base-border rounded-4px p-12 hover:border-base-faint transition-colors"
                      phx-click="select_task"
                      phx-click-value={task.id}
                    >
                      <div class="flex items-center gap-3">
                        <div class="w-14px h-14px rounded-full border-1.5 border-base-border flex-shrink-0">
                        </div>
                        <span class="font-400 text-13.5px text-base-content w-max">{task.title}</span>
                        <div class="flex-1"></div>
                        <span class={[
                          "mono text-11px",
                          task.overdue && "text-danger font-500",
                          not task.overdue && task.due_text == "today" && "text-accent font-500",
                          not task.overdue && task.due_text != "today" && "text-base-faint"
                        ]}>
                          {task.due_text}
                        </span>
                      </div>
                      <div class="flex items-center gap-2 mt-4">
                        <div class={[
                          "w-4px h-4px rounded-full",
                          task.priority == :p1 && "bg-danger",
                          task.priority == :p2 && "bg-accent",
                          task.priority == :p3 && "bg-p3",
                          !task.priority && "bg-dot-none"
                        ]}>
                        </div>
                        <span class="mono text-11px text-base-faint">{Enum.join(task.tags, ", ")}</span>
                      </div>
                    </button>
                  <% end %>
                </div>
              <% end %>
            </div>
          <% end %>
        </div>
      </div>

      <!-- Right: Rich editor (always visible) -->
      <div class={[
        "flex-1 flex flex-col bg-bg w-1/2",
        !@mobile_editor_open && "hidden md:flex"
      ]}>
        <!-- Mobile header -->
        <div class="md:hidden flex items-center justify-between px-20 py-4 border-b border-base-border">
          <div>
            <button
              class="mono text-11px text-base-faint hover:text-base-content transition-colors mr-8"
              phx-click="toggle_mobile_menu"
            >
              <%= t(:back) %>
            </button>
            <%= if @selected_task do %>
              <span class="text-13.5px font-500 text-base-content">{@selected_task.title}</span>
            <% else %>
              <span class="text-13.5px font-500 text-base-content"><%= t(:new_task) %></span>
            <% end %>
          </div>
          <div class="flex items-center gap-8">
            <%= if @selected_task do %>
              <button
                class="mono text-11px text-base-faint hover:text-base-content transition-colors"
                phx-click="close_detail"
              >
                <%= t(:close) %>
              </button>
            <% end %>
            <button class="bg-accent text-accent-fg mono text-11px font-500 px-8 py-4 rounded-3px hover:bg-accent-light transition-colors">
              <%= if @selected_task do %>
                <%= t(:save) %>
              <% else %>
                <%= t(:create) %>
              <% end %>
            </button>
          </div>
        </div>

        <!-- Desktop header -->
        <div class="hidden md:flex items-center justify-end px-20 py-4 border-b border-base-border gap-8">
      <%= if @selected_task do %>
        <button
          class="mono text-11px text-base-faint hover:text-base-content transition-colors"
          phx-click="close_detail"
        >
          <%= t(:close) %>
        </button>
      <% end %>
      <button class="bg-accent text-accent-fg mono text-11px font-500 px-12 py-5 rounded-3px hover:bg-accent-light transition-colors">
        <%= if @selected_task do %>
          <%= t(:save) %>
        <% else %>
          <%= t(:create) %>
        <% end %>
      </button>
    </div>

        <!-- Editor content -->
        <div id="editor-content" class="flex-1 overflow-y-auto px-12 pt-0" phx-hook=".EditorToolbar">
          <!-- Formatting toolbar (auto-hide on Obsidian) -->
          <div class="sticky top-0 bg-bg z-10 flex items-center gap-4 mb-20 py-4 opacity-0 hover:opacity-100 focus-within:opacity-100 transition-opacity duration-150">
            <button class="mono text-11px text-base-muted px-3 py-2 rounded-2px hover:bg-surface-raised hover:text-base-content transition-colors">
              B
            </button>
            <button class="mono text-11px text-base-muted px-3 py-2 rounded-2px hover:bg-surface-raised hover:text-base-content transition-colors italic">
              I
            </button>
            <button class="mono text-11px text-base-muted px-3 py-2 rounded-2px hover:bg-surface-raised hover:text-base-content transition-colors line-through">
              S
            </button>
            <button class="font-500 text-12px text-base-muted px-3 py-2 rounded-2px hover:bg-surface-raised hover:text-base-content transition-colors">
              H2
            </button>
            <button class="mono text-11px text-base-muted px-3 py-2 rounded-2px hover:bg-surface-raised hover:text-base-content transition-colors">
              •
            </button>
            <button class="mono text-11px text-base-muted px-3 py-2 rounded-2px hover:bg-surface-raised hover:text-base-content transition-colors">
              &lt;/&gt;
            </button>
          </div>

          <!-- Task title field (no border, looks like Obsidian) -->
          <div class="mb-16">
            <div
              class="font-500 text-19px text-base-content min-h-[28px] outline-none bg-transparent border-none"
              contenteditable="true"
              spellcheck="false"
              data-phx-target="title"
            >
              <%= if @selected_task do %>
                {@selected_task.title}
                <% else %>
                  <span class="text-base-faint italic"><%= t(:untitled) %></span>
                <% end %>
            </div>
            <div class="flex items-center gap-4 mt-6">
              <%= if @selected_task do %>
                <%= for tag <- @selected_task.tags do %>
                  <span class="mono text-10px text-base-muted px-3 py-1 rounded-3px border-1px border-base-faint">
                    {tag}
                  </span>
                <% end %>
              <% end %>
            </div>
          </div>

          <!-- Rich text body -->
          <div
            class="text-14px text-[#a5a6ae] leading-[1.65] outline-none"
            contenteditable="true"
          >
            <%= if @selected_task && @selected_task.notes && @selected_task.notes != "" do %>
              {@selected_task.notes}
             <% else %>
               <span class="text-base-faint italic"><%= t(:write_markdown) %></span>
             <% end %>
          </div>
        </div>
      </div>
    </div>
    """
  end

  def handle_event("change_language", %{"language" => language}, socket) do
    {:noreply, assign(socket, :language, language)}
  end

  defp generate_mock_tasks do
    []
  end
end
