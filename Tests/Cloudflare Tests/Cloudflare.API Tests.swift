import Byte
import Cloudflare
import Cloudflare_Test_Support
import Command
import Command_Interface
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Interface
import Interface_Test_Support
import JSON
import Model_Context_Protocol_Interface
import Model_Context_Protocol_Server
import Testing

extension Cloudflare.API {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Cloudflare.API.Test.Unit {
    static let account: Cloudflare.Account = "a1"

    @Test
    func `a copy posts the address of the video as JSON under the account`() throws {
        let copy = Cloudflare.Stream.Copy(url: IETF.RFC.`3986`.URI(unchecked: "https://example.com/e1.mp4"), meta: ["name": "e1"])
        let call = Cloudflare.API.Call.stream(.copy(account: Self.account, copy))
        let request = try Cloudflare.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/client/v4/accounts/a1/stream/copy")
        #expect(request.headers[.contentType].first?.text == "application/json")
        #expect(text(request.content) == #"{"url":"https://example.com/e1.mp4","meta":{"name":"e1"}}"#)
        #expect(try Cloudflare.API.Laws.reads(call))
    }

    @Test
    func `the details of a video are a get of its id`() throws {
        let call = Cloudflare.API.Call.stream(.details(account: Self.account, id: "v1"))
        let request = try Cloudflare.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/client/v4/accounts/a1/stream/v1")
        #expect(request.content == nil)
        #expect(try Cloudflare.API.Laws.reads(call))
    }

    @Test
    func `an edit posts only what it changes, in Stream's own keys`() throws {
        let edit = Cloudflare.Stream.Edit(
            meta: ["episode": 1],
            origins: ["example.com"],
            details: .init(title: "Episode 1", share: IETF.RFC.`3986`.URI(unchecked: "https://example.com/1")),
            thumbnail: 0.25
        )
        let call = Cloudflare.API.Call.stream(.edit(account: Self.account, id: "v1", edit))
        let request = try Cloudflare.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/client/v4/accounts/a1/stream/v1")
        #expect(
            text(request.content)
                == #"{"meta":{"episode":1},"allowedOrigins":["example.com"],"#
                + #""publicDetails":{"title":"Episode 1","share_link":"https://example.com/1"},"thumbnailTimestampPct":0.25}"#
        )
        #expect(try Cloudflare.API.Laws.reads(call))
    }

    @Test
    func `the list of videos asks newest first with asc false`() throws {
        let call = Cloudflare.API.Call.stream(.list(account: Self.account, .init(order: .descending, limit: 50)))
        let request = try Cloudflare.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/client/v4/accounts/a1/stream?asc=false&limit=50")
        #expect(try Cloudflare.API.Laws.reads(call))
    }

    @Test
    func `an image keeps the name of the uploaded file as Cloudflare reports it`() throws {
        let image = try Cloudflare.Images.Image.coder.parse(#"{"id":"i1","filename":"Shot 10:30/é?.png"}"#)

        #expect(image.filename == "Shot 10:30/é?.png")
    }

    @Test
    func `the list of images asks a page and its size`() throws {
        let call = Cloudflare.API.Call.images(.list(account: Self.account, .init(page: 2, size: 100)))
        let request = try Cloudflare.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/client/v4/accounts/a1/images/v1?page=2&per_page=100")
        #expect(try Cloudflare.API.Laws.reads(call))
    }

    @Test
    func `an upload from an address is form data with the url and the metadata as JSON`() throws {
        let upload = Cloudflare.Images.Upload(url: IETF.RFC.`3986`.URI(unchecked: "https://example.com/logo.png"), metadata: ["episode": "1"])
        let call = Cloudflare.API.Call.images(.upload(account: Self.account, upload))
        let request = try Cloudflare.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/client/v4/accounts/a1/images/v1")
        #expect(request.headers[.contentType].first?.text == "multipart/form-data; boundary=form-data-boundary")
        #expect(text(request.content).contains(#"name="metadata""# + "\r\nContent-Type: text/plain; charset=UTF-8\r\n\r\n" + #"{"episode":"1"}"# + "\r\n"))
        #expect(text(request.content).contains(#"name="url""# + "\r\nContent-Type: text/plain; charset=UTF-8\r\n\r\nhttps://example.com/logo.png\r\n"))
        #expect(try Cloudflare.API.Laws.reads(call))
    }

    @Test
    func `an upload that names an id and no metadata is read back as it was sent`() throws {
        let upload = Cloudflare.Images.Upload(url: IETF.RFC.`3986`.URI(unchecked: "https://example.com/logo.png"), id: "logo")
        let call = Cloudflare.API.Call.images(.upload(account: Self.account, upload))

        #expect(try Cloudflare.API.Laws.reads(call))
    }

    @Test
    func `an image id is the text it is made from`() {
        let literal: Cloudflare.Images.Image.ID = "logo"

        #expect(literal == Cloudflare.Images.Image.ID(String("logo")))
        #expect(literal.description == "logo")
    }

    @Test
    func `the MCP tools of the root are named by the path to each operation`() {
        let tools = ModelContextProtocol.Server.Tool.tools(of: Cloudflare.API.holding([], [], account: Self.account))

        #expect(
            tools.map(\.definition.name) == [
                "stream_copy", "stream_details", "stream_edit", "stream_list", "images_list", "images_upload",
            ]
        )
    }

    @Test
    func `the subcommands of the Stream contract are named by its operations`() {
        let subcommands = Command.Invocation.subcommands(of: Cloudflare.Stream.API.holding([], account: Self.account)).map(\.name)

        #expect(subcommands == ["copy", "details", "edit", "list"])
    }
}

extension Cloudflare.API.Test.Integration {
    static let account = Cloudflare.API.Test.Unit.account

    static let api = Cloudflare.API.holding([.invented(1), .invented(2)], [.invented(1), .invented(2), .invented(3)], account: account)

    @Test(.timeLimit(.minutes(1)))
    func `the root built over the served fake answers each call as the implementation does`() async throws {
        let cloudflare = Cloudflare.API(sending: Cloudflare.API.served(Self.api))
        let account = Self.account

        #expect(try await cloudflare.stream.details(account: account, id: "v1") == .invented(1))
        #expect(try await cloudflare.stream.list(account: account, .init(order: .descending)).map(\.id) == ["v2", "v1"])
        let edited = try await cloudflare.stream.edit(account: account, id: "v1", .init(meta: ["episode": 1]))
        #expect(edited.meta == ["episode": 1])
        #expect(edited.details == Cloudflare.Stream.Video.invented(1).details)
        let copied = try await cloudflare.stream.copy(account: account, .init(url: IETF.RFC.`3986`.URI(unchecked: "https://example.com/e3.mp4")))
        #expect(copied.id == "v3")
        #expect(try await cloudflare.images.list(account: account, .init(page: 2, size: 2)).images == [.invented(3)])
        let image = try await cloudflare.images.upload(
            account: account,
            .init(url: IETF.RFC.`3986`.URI(unchecked: "https://example.com/logo.png"), metadata: ["episode": "1"])
        )
        #expect(image.filename == "logo.png" && image.meta == ["episode": "1"])
        await #expect(throws: Cloudflare.Failure.missing) {
            try await cloudflare.stream.details(account: account, id: "v9")
        }
        await #expect(throws: Cloudflare.Failure.unknown) {
            try await cloudflare.stream.details(account: "a2", id: "v1")
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `a call sent through the answer equals the implementation called directly`() async {
        let stream = Interface.Path<Cloudflare.API, Cloudflare.API>.root.appending(Cloudflare.API.Structure.stream.self)
        let images = Interface.Path<Cloudflare.API, Cloudflare.API>.root.appending(Cloudflare.API.Structure.images.self)

        #expect(await Cloudflare.API.Laws.answers(Cloudflare.Stream.API.Details.self, .init(account: Self.account, id: "v1"), at: stream, as: Self.api))
        #expect(await Cloudflare.API.Laws.answers(Cloudflare.Stream.API.Details.self, .init(account: Self.account, id: "v9"), at: stream, as: Self.api))
        #expect(await Cloudflare.API.Laws.answers(Cloudflare.Stream.API.List.self, .init(account: Self.account, .init()), at: stream, as: Self.api))
        #expect(await Cloudflare.API.Laws.answers(Cloudflare.Images.API.List.self, .init(account: Self.account, .init(page: 1, size: 10)), at: images, as: Self.api))
    }

    @Test(.timeLimit(.minutes(1)))
    func `an answer of the API is read from its result, past the members it does not model`() async throws {
        let cloudflare = Cloudflare.API(sending: { _ in
            HTTP.Router.Response(
                status: .ok,
                headers: .init([]),
                content: bytes(
                    #"{"result":{"uid":"v1","creator":null,"thumbnail":"https://example.com/t.jpg","thumbnailTimestampPct":0.5,"#
                        + #""readyToStream":true,"status":{"state":"ready"},"meta":{"name":"e1.mp4","episode":1},"#
                        + #""allowedOrigins":["example.com"],"publicDetails":{"title":"Episode 1","share_link":null,"#
                        + #""channel_link":null,"logo":null},"size":1000,"duration":60.5},"#
                        + #""success":true,"errors":[],"messages":[]}"#
                )
            )
        })

        let video = try await cloudflare.stream.details(account: Self.account, id: "v1")

        #expect(video.id == "v1" && video.ready && video.size == 1_000 && video.duration == 60.5)
        #expect(video.meta == ["name": "e1.mp4", "episode": 1])
        #expect(video.details == .init(title: "Episode 1"))
    }

    @Test(.timeLimit(.minutes(1)))
    func `no answer is unreachable, an answer that is no result is unreadable, and an empty error status is a refusal`() async {
        struct Offline: Swift.Error {}
        let offline = Cloudflare.API(sending: { _ in throw Offline() })
        let garbled = Cloudflare.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: .init([]), content: bytes("<html>")) })
        let empty = Cloudflare.API(sending: { _ in HTTP.Router.Response(status: .internalServerError, headers: .init([]), content: nil) })

        await #expect(throws: Cloudflare.Failure.unreachable) {
            try await offline.stream.details(account: Self.account, id: "v1")
        }
        await #expect(throws: Cloudflare.Failure.unreadable) {
            try await garbled.stream.details(account: Self.account, id: "v1")
        }
        await #expect(throws: Cloudflare.Failure.refused([], .internalServerError)) {
            try await empty.stream.details(account: Self.account, id: "v1")
        }
    }

    @Test(.timeLimit(.minutes(1)))
    func `an error status is a refusal with Cloudflare's errors, and so is success false`() async {
        let missing = Cloudflare.API(sending: { _ in
            HTTP.Router.Response(
                status: .notFound,
                headers: .init([]),
                content: bytes(#"{"result":null,"success":false,"errors":[{"code":10005,"message":"Not Found"}],"messages":[]}"#)
            )
        })
        let refusing = Cloudflare.API(sending: { _ in
            HTTP.Router.Response(
                status: .ok,
                headers: .init([]),
                content: bytes(#"{"result":null,"success":false,"errors":[{"code":10000,"message":"Authentication error"}],"messages":[]}"#)
            )
        })

        await #expect(throws: Cloudflare.Failure.missing) {
            try await missing.stream.details(account: Self.account, id: "v9")
        }
        await #expect(throws: Cloudflare.Failure.refused([.init(code: 10_000, message: "Authentication error")], .ok)) {
            try await refusing.stream.details(account: Self.account, id: "v1")
        }
    }
}
