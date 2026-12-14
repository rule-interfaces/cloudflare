public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import JSON

@frozen public enum Cloudflare {}

extension Cloudflare {
    public typealias Envelope<Value: JSON.Coding> = HTTP.Reply.Answer<HTTP.Reply.JSON<JSON.Object<Value>>, Cloudflare.Failure.Refusal>

    public static func envelope<Value: JSON.Coding>(_ coder: Value) -> Envelope<Value> {
        .init(HTTP.Reply.JSON(JSON.Object(JSON.Member("result", coder))), or: Cloudflare.Failure.refusal)
    }
}
