import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(nulls: .omitted)
    @frozen public struct Error: JSON.Coded, Hashable, Sendable {
        public var code: Cardinal
        @Absent("")
        public var message: String

        public init(code: Cardinal, message: String) {
            self.code = code
            self.message = message
        }
    }
}
