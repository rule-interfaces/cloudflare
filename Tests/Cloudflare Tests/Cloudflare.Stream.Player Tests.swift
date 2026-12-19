import Cloudflare
import IETF_RFC_3986
import Testing

extension Cloudflare.Stream.Player {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct `Edge Case` {}
    }
}

extension Cloudflare.Stream.Player.Test.Unit {
    static let base = "https://customer-f33zs165nr7gyfy4.cloudflarestream.com/5d5bc37ffcf54c9b82e996823bffbb81/iframe"

    static func player(
        start: UInt? = nil,
        poster: IETF.RFC.`3986`.URI? = nil,
        ad: IETF.RFC.`3986`.URI? = nil,
        autoplay: Bool = false
    ) -> Cloudflare.Stream.Player {
        .init(
            subdomain: "customer-f33zs165nr7gyfy4",
            video: "5d5bc37ffcf54c9b82e996823bffbb81",
            start: start,
            poster: poster,
            ad: ad,
            autoplay: autoplay
        )
    }

    @Test
    func `a player with no options is the iframe of the video on the customer subdomain`() throws {
        #expect(try Self.player().address().value == Self.base)
    }

    @Test
    func `autoplay is the query autoplay=true`() throws {
        #expect(try Self.player(autoplay: true).address().value == Self.base + "?autoplay=true")
    }

    @Test
    func `the poster is its address percent-encoded`() throws {
        let poster = IETF.RFC.`3986`.URI(unchecked: "https://example.com/p.jpg?w=1&h=2")
        #expect(
            try Self.player(poster: poster).address().value
                == Self.base + "?poster=https%3A%2F%2Fexample.com%2Fp.jpg%3Fw%3D1%26h%3D2"
        )
    }

    @Test
    func `the start is startTime in seconds`() throws {
        #expect(try Self.player(start: 90).address().value == Self.base + "?startTime=90")
    }

    @Test
    func `the ad is ad-url percent-encoded`() throws {
        let ad = IETF.RFC.`3986`.URI(unchecked: "https://ads.example.com/vast.xml")
        #expect(
            try Self.player(ad: ad).address().value
                == Self.base + "?ad-url=https%3A%2F%2Fads.example.com%2Fvast.xml"
        )
    }

    @Test
    func `every option together joins its query in one order`() throws {
        let address = try Self.player(
            start: 5,
            poster: IETF.RFC.`3986`.URI(unchecked: "https://example.com/p.jpg"),
            ad: IETF.RFC.`3986`.URI(unchecked: "https://ads.example.com/v"),
            autoplay: true
        ).address()
        #expect(
            address.value
                == Self.base
                + "?autoplay=true&poster=https%3A%2F%2Fexample.com%2Fp.jpg&startTime=5&ad-url=https%3A%2F%2Fads.example.com%2Fv"
        )
    }
}

extension Cloudflare.Stream.Player.Test.`Edge Case` {
    @Test
    func `a start of zero is left out`() throws {
        #expect(try Cloudflare.Stream.Player.Test.Unit.player(start: 0).address().value == Cloudflare.Stream.Player.Test.Unit.base)
    }

    @Test
    func `a subdomain that is not one host label throws`() {
        for subdomain in ["", "customer-x.evil.com", "a/b", "-a", "a-", "a b"] {
            #expect(throws: IETF.RFC.`3986`.Error.self, "\(subdomain)") {
                try Cloudflare.Stream.Player(subdomain: subdomain, video: "v1").address()
            }
        }
    }

    @Test
    func `an empty video throws and a video with a slash is percent-encoded`() throws {
        #expect(throws: IETF.RFC.`3986`.Error.self) {
            try Cloudflare.Stream.Player(subdomain: "customer-a", video: "").address()
        }
        #expect(
            try Cloudflare.Stream.Player(subdomain: "customer-a", video: "a/b").address().value
                == "https://customer-a.cloudflarestream.com/a%2Fb/iframe"
        )
    }
}
