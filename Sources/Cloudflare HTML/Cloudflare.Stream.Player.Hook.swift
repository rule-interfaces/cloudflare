#if HTML
    public import Cloudflare

    extension Cloudflare.Stream.Player {
        public enum Hook {}
    }

    extension Cloudflare.Stream.Player.Hook {
        public static let player = "data-stream-player"
        public static let progress = "data-stream-player-progress"
        public static let time = "data-stream-player-time"
    }
#endif
