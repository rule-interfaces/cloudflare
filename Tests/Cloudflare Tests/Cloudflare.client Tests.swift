#if HTTPClient
    import Cloudflare
    import Cloudflare_HTTP_Client
    import Cloudflare_Test_Support
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    extension Cloudflare {
        @Suite
        struct Test {
            @Suite
            struct Integration {}
        }
    }

    extension Cloudflare.Test.Integration {
        @Test(.timeLimit(.minutes(1)))
        func `the root built with a token sends each call to Cloudflare's origin with the token`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let fake = Cloudflare.API.served(.holding([.invented(1)], [], account: "a1"))
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return await fake(request)
            }
            let cloudflare = Cloudflare.API(over: try Cloudflare.client(token: "t1", over: network))

            #expect(try await cloudflare.stream.details(account: "a1", id: "v1") == .invented(1))
            let request = try #require(asked.withLock { $0.first })
            #expect(request.target.reference == "https://api.cloudflare.com/client/v4/accounts/a1/stream/v1")
            #expect(request.headers[.authorization].first?.text == "Bearer t1")
        }
    }
#endif
