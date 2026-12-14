public import Cloudflare

extension Cloudflare.Images.Image {
    public static func invented(_ number: Cardinal) -> Self {
        Self(
            id: Cloudflare.Images.Image.ID(rawValue: "i\(number)"),
            filename: "image-\(number).png",
            meta: [:],
            variants: [IETF.RFC.`3986`.URI(unchecked: "https://imagedelivery.net/hash/i\(number)/public")],
            creator: nil
        )
    }
}
