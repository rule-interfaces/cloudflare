public import Cloudflare

extension Cloudflare.API {
    public static func holding(
        _ videos: [Cloudflare.Stream.Video],
        _ images: [Cloudflare.Images.Image],
        account: Cloudflare.Account
    ) -> Self {
        Self(stream: .holding(videos, account: account), images: .holding(images, account: account))
    }

    public static func served(_ api: Cloudflare.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
