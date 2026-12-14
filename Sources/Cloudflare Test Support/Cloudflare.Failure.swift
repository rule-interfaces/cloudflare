public import Cloudflare

extension Cloudflare.Failure {
    public static var unknown: Self {
        .refused([Cloudflare.Error(code: 10_000, message: "Authentication error")], .forbidden)
    }

    public static var missing: Self {
        .refused([Cloudflare.Error(code: 10_005, message: "Not Found")], .notFound)
    }
}
