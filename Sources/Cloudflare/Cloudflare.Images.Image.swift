import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Images {
    @Coded(nulls: .omitted)
    @frozen public struct Image: JSON.Coded, Hashable, Sendable {
        public var id: ID
        // swift-linter:disable:next raw concept
        // REASON: Cloudflare reports the name of the uploaded file as it was given; it is never a path on this machine.
        public var filename: String?
        @Absent([:])
        public var meta: [String: JSON]
        @Absent([])
        public var variants: [IETF.RFC.`3986`.URI]
        public var creator: String?

        // swift-linter:disable:next raw concept
        // REASON: Cloudflare reports the name of the uploaded file as it was given; it is never a path on this machine.
        public init(id: ID, filename: String?, meta: [String: JSON], variants: [IETF.RFC.`3986`.URI], creator: String?) {
            self.id = id
            self.filename = filename
            self.meta = meta
            self.variants = variants
            self.creator = creator
        }
    }
}
