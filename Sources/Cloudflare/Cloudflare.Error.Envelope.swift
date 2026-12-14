import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Error {
    @Coded(nulls: .omitted)
    @frozen public struct Envelope: JSON.Coded, Hashable, Sendable {
        public var success: Bool?
        @Absent([])
        public var errors: [Cloudflare.Error]

        public init(success: Bool?, errors: [Cloudflare.Error]) {
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare.Error.Envelope {
    public var refuses: Bool { success == false }
}
