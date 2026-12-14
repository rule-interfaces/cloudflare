import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare.Stream {
    @Coded(nulls: .omitted)
    @frozen public struct Copy: JSON.Coded, Hashable, Sendable {
        public var url: IETF.RFC.`3986`.URI
        public var meta: [String: JSON]?
        @Named("allowedOrigins")
        public var origins: [String]?
        @Named("thumbnailTimestampPct")
        public var thumbnail: Double?

        public init(
            url: IETF.RFC.`3986`.URI,
            meta: [String: JSON]? = nil,
            origins: [String]? = nil,
            thumbnail: Double? = nil
        ) {
            self.url = url
            self.meta = meta
            self.origins = origins
            self.thumbnail = thumbnail
        }
    }
}
