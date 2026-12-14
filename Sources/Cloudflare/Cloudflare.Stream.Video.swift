import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Stream {
    @Coded(nulls: .omitted)
    @frozen public struct Video: JSON.Coded, Hashable, Sendable {
        @Named("uid")
        public var id: ID
        @Named("allowedOrigins")
        @Absent([])
        public var origins: [String]
        @Absent([:])
        public var meta: [String: JSON]
        @Named("publicDetails")
        public var details: Details?
        public var size: Cardinal?
        public var duration: Double?
        @Named("readyToStream")
        @Absent(false)
        public var ready: Bool
        @Named("thumbnailTimestampPct")
        public var thumbnail: Double?

        public init(
            id: ID,
            origins: [String],
            meta: [String: JSON],
            details: Details?,
            size: Cardinal?,
            duration: Double?,
            ready: Bool,
            thumbnail: Double?
        ) {
            self.id = id
            self.origins = origins
            self.meta = meta
            self.details = details
            self.size = size
            self.duration = duration
            self.ready = ready
            self.thumbnail = thumbnail
        }
    }
}
