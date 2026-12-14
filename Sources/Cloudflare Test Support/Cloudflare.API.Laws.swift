public import Cloudflare
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import Interface

extension Cloudflare.API {
    @frozen
    public enum Laws {}
}

extension Cloudflare.API.Laws {
    public static func reads(_ call: Cloudflare.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Cloudflare.API.router)
    }

    public static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Cloudflare.API, Head.Owner>,
        as implementation: Cloudflare.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, at: path, as: implementation)
    }
}
