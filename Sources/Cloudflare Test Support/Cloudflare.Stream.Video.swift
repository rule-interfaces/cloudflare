public import Cloudflare

extension Cloudflare.Stream.Video {
    public static func invented(_ number: Cardinal) -> Self {
        Self(
            id: Cloudflare.Stream.Video.ID(rawValue: "v\(number)"),
            origins: ["example.com"],
            meta: ["name": .string("episode-\(number).mp4")],
            details: Details(title: "Episode \(number)", share: IETF.RFC.`3986`.URI(unchecked: "https://example.com/episodes/\(number)")),
            size: 1_000,
            duration: 60,
            ready: true,
            thumbnail: 0.5
        )
    }
}
