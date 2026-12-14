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
        // swift-linter:disable:next compound identifier
        // REASON: Cloudflare names this query field per_page (https://developers.cloudflare.com/api/resources/images/subresources/v1/methods/list/).
        public var perPage: Cardinal?
        public var creator: String?

        public init(page: Cardinal? = nil, perPage: Cardinal? = nil, creator: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.creator = creator
        }
    }
}
