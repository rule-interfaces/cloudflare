public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import JSON

extension Cloudflare.Stream.API.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.account
        "stream"
        HTTP.Query.form(Cloudflare.Stream.Query.self, allowing: .unreserved)
    }

    public static var reply: Cloudflare.Envelope<JSON.Array<Cloudflare.Stream.Video.Coder>> {
        Cloudflare.envelope(JSON.Array(Cloudflare.Stream.Video.coder))
    }
}
