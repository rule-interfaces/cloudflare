#if HTTPClient
    public import Cloudflare
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110

    extension Cloudflare {
        public static var origin: IETF.RFC.`3986`.URI { IETF.RFC.`3986`.URI(unchecked: "https://api.cloudflare.com") }

        public static func client(token: String, over client: HTTP.Client) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token)
        }
    }
#endif
