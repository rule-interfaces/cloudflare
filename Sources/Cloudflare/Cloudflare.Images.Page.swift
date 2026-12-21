import Coder_Macros
public import Form
public import Form_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Images {
    @Form(keys: .snake)
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Page: Form.Coded, JSON.Coded, Hashable, Sendable {
        public var page: Cardinal?
        @Named("per_page")
        public var size: Cardinal?
        public var creator: String?

        public init(page: Cardinal? = nil, size: Cardinal? = nil, creator: String? = nil) {
            self.page = page
            self.size = size
            self.creator = creator
        }
    }
}
