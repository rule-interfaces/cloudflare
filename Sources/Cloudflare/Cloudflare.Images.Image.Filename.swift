public import JSON

extension Cloudflare.Images.Image {
    @frozen public struct Filename: RawRepresentable, Hashable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Cloudflare.Images.Image.Filename: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Cloudflare.Images.Image.Filename: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Cloudflare.Images.Image.Filename: JSON.Coded {}
