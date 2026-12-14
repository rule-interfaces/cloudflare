import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Stream {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Query: Form.Coded, JSON.Coded, Hashable, Sendable {
        @Named("asc")
        public var order: Cloudflare.Stream.Order?
        public var limit: Cardinal?
        public var search: String?
        public var creator: String?

        public init(
            order: Cloudflare.Stream.Order? = nil,
            limit: Cardinal? = nil,
            search: String? = nil,
            creator: String? = nil
        ) {
            self.order = order
            self.limit = limit
            self.search = search
            self.creator = creator
        }
    }
}
