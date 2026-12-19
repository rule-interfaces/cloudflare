public import IETF_RFC_3986

extension Cloudflare.Stream {
    @frozen public struct Player: Hashable, Sendable {
        public var subdomain: String
        public var video: Cloudflare.Stream.Video.ID
        public var start: UInt?
        public var poster: IETF.RFC.`3986`.URI?
        public var ad: IETF.RFC.`3986`.URI?
        public var autoplay: Bool

        public init(
            subdomain: String,
            video: Cloudflare.Stream.Video.ID,
            start: UInt? = nil,
            poster: IETF.RFC.`3986`.URI? = nil,
            ad: IETF.RFC.`3986`.URI? = nil,
            autoplay: Bool = false
        ) {
            self.subdomain = subdomain
            self.video = video
            self.start = start
            self.poster = poster
            self.ad = ad
            self.autoplay = autoplay
        }
    }
}

extension Cloudflare.Stream.Player {
    public func address() throws(IETF.RFC.`3986`.Error) -> IETF.RFC.`3986`.URI {
        let label = subdomain.utf8
        guard
            !label.isEmpty, label.first != UInt8(ascii: "-"), label.last != UInt8(ascii: "-"),
            label.allSatisfy(Self.label.contains)
        else { throw .invalidComponent(subdomain) }
        guard !video.description.isEmpty else { throw .invalidComponent(video.description) }
        var query: [String] = []
        if autoplay { query.append("autoplay=true") }
        if let poster { query.append("poster=" + Self.encoded(poster.value)) }
        if let start, start > 0 { query.append("startTime=" + String(start)) }
        if let ad { query.append("ad-url=" + Self.encoded(ad.value)) }
        let path = "https://" + subdomain + ".cloudflarestream.com/" + Self.encoded(video.description) + "/iframe"
        return try IETF.RFC.`3986`.URI(query.isEmpty ? path : path + "?" + query.joined(separator: "&"))
    }

    private static let label = IETF.RFC.`3986`.ByteSet(
        ascii: "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-"
    )

    private static func encoded(_ text: String) -> String {
        String(decoding: IETF.RFC.`3986`.percentEncode(Array(text.utf8), allowing: .unreserved), as: UTF8.self)
    }
}
