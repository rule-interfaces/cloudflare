#if HTML
    public import Cloudflare
    public import HTML

    extension Cloudflare.Stream.Player {
        public struct View: Sendable, Hashable {
            public let address: IETF.RFC.`3986`.URI
            public let title: String
            public let progress: String?

            public init(
                _ player: Cloudflare.Stream.Player,
                title: String,
                progress: String? = nil
            ) throws(IETF.RFC.`3986`.Error) {
                self.address = try player.address()
                self.title = title
                self.progress = progress
            }
        }
    }

    extension Cloudflare.Stream.Player.View: HTML.View {
        public var body: some HTML.View {
            HTML.Tag.Element(for: WHATWG.HTML.InlineFrame.Element.self) { HTML.Empty() }
                .attribute("src", address.value)
                .attribute("title", title)
                .attribute("loading", "lazy")
                .attribute("style", "border: none; position: absolute; top: 0; left: 0; height: 100%; width: 100%;")
                .attribute("allow", "accelerometer; gyroscope; autoplay; encrypted-media; picture-in-picture;")
                .attribute("allowfullscreen", "true")
                .attribute(Cloudflare.Stream.Player.Hook.player, "")
                .attribute(Cloudflare.Stream.Player.Hook.progress, progress)
        }
    }
#endif
