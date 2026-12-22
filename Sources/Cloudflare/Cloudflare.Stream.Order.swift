public import Form
public import JSON

extension Cloudflare.Stream {
    @frozen public enum Order: String, Hashable, CaseIterable {
        case ascending = "true"
        case descending = "false"
    }
}

extension Cloudflare.Stream.Order: JSON.Coded, Form.Coded {}
