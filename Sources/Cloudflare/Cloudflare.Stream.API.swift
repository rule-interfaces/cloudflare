public import HTTP
public import HTTP_Router_Interface
public import Interface
public import JSON
import JSON_Macros

extension Cloudflare.Stream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"], inputAttributes: "@Coded(nulls: .omitted)")
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            func copy(
                account: Cloudflare.Account,
                _ copy: Cloudflare.Stream.Copy
            ) async throws(Cloudflare.Failure) -> Cloudflare.Stream.Video

            func details(
                account: Cloudflare.Account,
                id: Cloudflare.Stream.Video.ID
            ) async throws(Cloudflare.Failure) -> Cloudflare.Stream.Video

            func edit(
                account: Cloudflare.Account,
                id: Cloudflare.Stream.Video.ID,
                _ edit: Cloudflare.Stream.Edit
            ) async throws(Cloudflare.Failure) -> Cloudflare.Stream.Video

            func list(
                account: Cloudflare.Account,
                _ query: Cloudflare.Stream.Query
            ) async throws(Cloudflare.Failure) -> [Cloudflare.Stream.Video]
        }
    }
}

extension Cloudflare.Stream.API: HTTP.Interface {}

extension Cloudflare.Stream.API.Copy.Input: JSON.Coded {}

extension Cloudflare.Stream.API.Details.Input: JSON.Coded {}

extension Cloudflare.Stream.API.Edit.Input: JSON.Coded {}

extension Cloudflare.Stream.API.List.Input: JSON.Coded {}
