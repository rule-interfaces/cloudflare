public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Cloudflare {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var stream: Cloudflare.Stream.API { get }
            var images: Cloudflare.Images.API { get }
        }
    }
}

extension Cloudflare.API: HTTP.Interface {}
