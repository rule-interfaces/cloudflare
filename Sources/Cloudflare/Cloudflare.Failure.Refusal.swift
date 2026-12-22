import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Cloudflare.Failure {
    @frozen public struct Refusal {
        public init() {}
    }
}

extension Cloudflare.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Cloudflare.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Cloudflare.Failure {
        let envelope = Self.envelope(in: input.content ?? [])
        if input.status.isClientError || input.status.isServerError {
            input.content = nil
            return .refused(envelope?.errors ?? [], input.status)
        }
        guard let envelope, envelope.refuses else { throw .mismatch }
        input.content = nil
        return .refused(envelope.errors, input.status)
    }

    public func serialize(_ output: Cloudflare.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let errors, let status) = output else { throw .unprintable }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Cloudflare.Error.Envelope.coder.serialize(.init(success: false, errors: errors), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Cloudflare.Failure.Refusal {
    static func envelope(in content: [Byte]) -> Cloudflare.Error.Envelope? {
        do throws(JSON.Error) {
            return try Cloudflare.Error.Envelope.coder.parse(content.span)
        } catch {
            return nil
        }
    }
}

extension Cloudflare.Failure.Refusal: Swift.Equatable {}
extension Cloudflare.Failure.Refusal: Swift.Hashable {}
