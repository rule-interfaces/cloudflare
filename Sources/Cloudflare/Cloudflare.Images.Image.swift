import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Images {
    @Coded(nulls: .omitted)
    @frozen public struct Image: JSON.Coded, Hashable {
        public var id: ID
        public var filename: Filename?
        @Absent([:])
        public var meta: [String: JSON]
        @Absent([])
        public var variants: [IETF.RFC.`3986`.URI]
        public var creator: String?

        public init(id: ID, filename: Filename?, meta: [String: JSON], variants: [IETF.RFC.`3986`.URI], creator: String?) {
            self.id = id
            self.filename = filename
            self.meta = meta
            self.variants = variants
            self.creator = creator
        }
    }
}
