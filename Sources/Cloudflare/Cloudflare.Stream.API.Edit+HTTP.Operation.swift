public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import JSON

extension Cloudflare.Stream.API.Edit: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.account
        "stream"
        \.id
        HTTP.Body.json(Cloudflare.Stream.Edit.self)
    }

    public static var reply: Cloudflare.Envelope<Cloudflare.Stream.Video.Coder> {
        Cloudflare.envelope(Cloudflare.Stream.Video.coder)
    }
}
