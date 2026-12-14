import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Stream {
    @Coded(nulls: .omitted)
    @frozen public struct Edit: JSON.Coded, Hashable, Sendable {
        public var meta: [String: JSON]?
        @Named("allowedOrigins")
        public var origins: [String]?
        @Named("publicDetails")
        public var details: Cloudflare.Stream.Video.Details?
        @Named("thumbnailTimestampPct")
        public var thumbnail: Double?

        public init(
            meta: [String: JSON]? = nil,
            origins: [String]? = nil,
            details: Cloudflare.Stream.Video.Details? = nil,
            thumbnail: Double? = nil
        ) {
            self.meta = meta
            self.origins = origins
            self.details = details
            self.thumbnail = thumbnail
        }
    }
}
