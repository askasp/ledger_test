import { Socket } from "phoenix";
import { LiveSocket } from "phoenix_live_view";
let csrfToken = document
  .querySelector("meta[name='csrf-token']")
  .getAttribute("content");

let liveSocket = new LiveSocket("/live", Socket, {
  longPollFallbackMs: 2500,
  params: { _csrf_token: csrfToken },
  hooks: {
    EditorToolbar: {
      mounted() {
        let timeout;
        this.el.addEventListener("mouseenter", () => {
          clearTimeout(timeout);
          this.el.classList.remove("opacity-0");
        });
        this.el.addEventListener("mouseleave", () => {
          timeout = setTimeout(() => {
            if (!this.el.querySelector("[contenteditable]:focus")) {
              this.el.classList.add("opacity-0");
            }
          }, 1500);
        });
        // Also hide on initial load
        setTimeout(() => {
          this.el.classList.add("opacity-0");
        }, 1000);
      },
    },
  },
});

topbar.config({ barColors: { 0: "#29d" }, shadowColor: "rgba(0, 0, 0, .3)" });
window.addEventListener("phx:page-loading-start", (_info) => topbar.show(30));
window.addEventListener("phx:page-loading-stop", (_info) => topbar.hide());

liveSocket.connect();

window.addEventListener("keydown", (e) => {
  if ((e.metaKey || e.ctrlKey) && e.key === "s") {
    e.preventDefault();
    liveSocket.exec("save");
  }
});

if (window.liveSocket) {
  window.liveSocket = liveSocket;
}
