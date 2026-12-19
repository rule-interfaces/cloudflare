#if HTML
    public import Cloudflare
    public import HTML

    extension Cloudflare.Stream.Player {
        public enum Script {}
    }

    extension Cloudflare.Stream.Player.Script {
        public static let percent = "percent"
        public static let hash = "#t"

        public static let source: WHATWG.HTML.Script.Text = #"""
            (() => {
              const d = document, w = window;
              const shown = (f) => {
                const r = f.getBoundingClientRect();
                return r.bottom > 0 && r.right > 0 && r.top < (w.innerHeight || d.documentElement.clientHeight) && r.left < (w.innerWidth || d.documentElement.clientWidth);
              };
              const bind = (f) => {
                if (f.streamPlayer) return f.streamPlayer;
                const p = w.Stream(f), to = f.getAttribute("data-stream-player-progress");
                let sent = null;
                if (to) p.addEventListener("timeupdate", () => {
                  const length = Number(p.duration);
                  if (!(length > 0)) return;
                  const percent = Math.min(100, Math.max(0, Math.round(Number(p.currentTime) / length * 100)));
                  if (percent === sent) return;
                  sent = percent;
                  fetch(to, {
                    method: "POST",
                    headers: { "Content-Type": "application/x-www-form-urlencoded" },
                    body: "percent=" + percent,
                    credentials: "same-origin",
                    keepalive: true,
                  }).catch(() => {});
                });
                f.streamPlayer = p;
                return p;
              };
              const start = () => {
                if (typeof w.Stream !== "function") return;
                const frames = [...d.querySelectorAll("iframe[data-stream-player]")];
                if (!frames.length) return;
                frames.forEach(bind);
                const frame = frames[0], player = frame.streamPlayer;
                const t = /^#t(\d+)$/.exec(location.hash);
                if (t) player.currentTime = Number(t[1]);
                if (w.streamPlayerLinks) return;
                w.streamPlayerLinks = true;
                d.addEventListener("click", (e) => {
                  if (e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
                  const a = e.target.closest && e.target.closest("[data-stream-player-time]");
                  if (!a) return;
                  const s = Number(a.getAttribute("data-stream-player-time"));
                  if (!Number.isFinite(s) || s < 0) return;
                  const f = d.querySelector("iframe[data-stream-player]");
                  if (!f || !f.streamPlayer) return;
                  if (shown(f)) e.preventDefault();
                  f.streamPlayer.currentTime = s;
                  const played = f.streamPlayer.play();
                  if (played && played.catch) played.catch(() => {});
                });
              };
              if (typeof w.Stream === "function") start();
              else w.addEventListener("load", start);
            })();
            """#
    }
#endif
