import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare.Images {
    @Coded
    @frozen public struct List: JSON.Coded, Hashable, Sendable {
        @Absent([])
        public var images: [Cloudflare.Images.Image]

        public init(images: [Cloudflare.Images.Image]) {
            self.images = images
        }
    }
}
