public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import JSON

extension Cloudflare.Images.API.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.account
        "images/v1"
        HTTP.Query.form(Cloudflare.Images.Page.self, allowing: .unreserved)
    }

    public static var reply: Cloudflare.Envelope<Cloudflare.Images.List.Coder> {
        Cloudflare.envelope(Cloudflare.Images.List.coder)
    }
}
