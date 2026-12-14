import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Stream.Video {
    @Coded(nulls: .omitted)
    @frozen public struct Details: JSON.Coded, Hashable, Sendable {
        public var title: String?
        @Named("share_link")
        public var share: IETF.RFC.`3986`.URI?
        @Named("channel_link")
        public var channel: IETF.RFC.`3986`.URI?
        public var logo: IETF.RFC.`3986`.URI?

        public init(title: String? = nil, share: IETF.RFC.`3986`.URI? = nil, channel: IETF.RFC.`3986`.URI? = nil, logo: IETF.RFC.`3986`.URI? = nil) {
            self.title = title
            self.share = share
            self.channel = channel
            self.logo = logo
        }
    }
}
