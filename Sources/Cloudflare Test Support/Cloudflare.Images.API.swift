public import Cloudflare

extension Cloudflare.Images.API {
    public static func holding(_ images: [Cloudflare.Images.Image], account: Cloudflare.Account) -> Self {
        Self(
            list: { input throws(Cloudflare.Failure) in
                guard input.account == account else { throw .unknown }
                let size = Int(bitPattern: input.page.size ?? 1_000)
                let start = (Int(bitPattern: input.page.page ?? 1) - 1) * size
                guard start >= 0, start < images.count else { return Cloudflare.Images.List(images: []) }
                return Cloudflare.Images.List(images: Array(images[start..<min(start + size, images.count)]))
            },
            upload: { input throws(Cloudflare.Failure) in
                guard input.account == account else { throw .unknown }
                let filename = input.upload.url.value.split(separator: "/").last.map { Cloudflare.Images.Image.Filename(rawValue: String($0)) }
                let id = input.upload.id ?? Cloudflare.Images.Image.ID(rawValue: "i\(images.count + 1)")
                return Cloudflare.Images.Image(
                    id: id,
                    filename: filename,
                    meta: input.upload.metadata,
                    variants: [IETF.RFC.`3986`.URI(unchecked: "https://imagedelivery.net/hash/\(id)/public")],
                    creator: input.upload.creator
                )
            }
        )
    }
}
