#if HTML
    public import Cloudflare
    public import HTML

    extension Cloudflare.Stream.Player {
        public struct SDK: Sendable, Hashable {
            public init() {}
        }
    }

    extension Cloudflare.Stream.Player.SDK {
        public static let address = "https://embed.cloudflarestream.com/embed/sdk.latest.js"
    }

    extension Cloudflare.Stream.Player.SDK: HTML.View {
        public var body: some HTML.View {
            HTML.Tag.Element(for: WHATWG.HTML.Script.Element.self) { HTML.Empty() }
                .attribute("src", Self.address)
        }
    }
#endif
