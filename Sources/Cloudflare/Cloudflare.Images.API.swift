public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Cloudflare.Images {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            func list(
                account: Cloudflare.Account,
                _ page: Cloudflare.Images.Page
            ) async throws(Cloudflare.Failure) -> Cloudflare.Images.List

            func upload(
                account: Cloudflare.Account,
                _ upload: Cloudflare.Images.Upload
            ) async throws(Cloudflare.Failure) -> Cloudflare.Images.Image
        }
    }
}

extension Cloudflare.Images.API: HTTP.Interface {}

extension Cloudflare.Images.API.List.Input: JSON.Coded {}

extension Cloudflare.Images.API.Upload.Input: JSON.Coded {}
