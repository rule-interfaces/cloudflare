#if HTML
    import Cloudflare
    import Cloudflare_HTML
    import HTML
    import IETF_RFC_3986
    import Testing

    extension Cloudflare.Stream.Player.View {
        @Suite
        struct Test {
            @Suite
            struct Unit {}
        }
    }

    extension Cloudflare.Stream.Player.View.Test.Unit {
        static let player = Cloudflare.Stream.Player(subdomain: "customer-a", video: "v1", start: 30, autoplay: true)

        @Test
        func `the iframe carries the player's address and the hooks the script reads`() throws {
            let view = try String(Cloudflare.Stream.Player.View(Self.player, title: "Episode 1", progress: "/watch/v1?a=b&c=d"))
            #expect(view.hasPrefix("<iframe "))
            #expect(view.contains(#"src="https://customer-a.cloudflarestream.com/v1/iframe?autoplay=true&amp;startTime=30""#))
            #expect(view.contains(#"title="Episode 1""#))
            #expect(view.contains(#"allow="accelerometer; gyroscope; autoplay; encrypted-media; picture-in-picture;""#))
            #expect(view.contains(#"allowfullscreen="true""#))
            #expect(view.contains(" " + Cloudflare.Stream.Player.Hook.player + " "))
            #expect(view.contains(Cloudflare.Stream.Player.Hook.progress + #"="/watch/v1?a=b&amp;c=d""#))
            #expect(view.hasSuffix("</iframe>"))
        }

        @Test
        func `an iframe without a progress address has no progress hook`() throws {
            let view = try String(Cloudflare.Stream.Player.View(Self.player, title: "Episode 1"))
            #expect(!view.contains(Cloudflare.Stream.Player.Hook.progress + "="))
        }

        @Test
        func `the SDK is the script element of Cloudflare's player SDK`() throws {
            #expect(
                try String(Cloudflare.Stream.Player.SDK())
                    == #"<script src="https://embed.cloudflarestream.com/embed/sdk.latest.js"></script>"#
            )
        }

        @Test
        func `the hooks are data attributes under the player's own names`() {
            #expect(Cloudflare.Stream.Player.Hook.player == "data-stream-player")
            #expect(Cloudflare.Stream.Player.Hook.progress == "data-stream-player-progress")
            #expect(Cloudflare.Stream.Player.Hook.time == "data-stream-player-time")
        }

        @Test
        func `the script reads every hook, the field and the hash by the player's own names`() {
            let script = Cloudflare.Stream.Player.Script.source.rawValue
            for name in [
                Cloudflare.Stream.Player.Hook.progress, "[" + Cloudflare.Stream.Player.Hook.time + "]",
                Cloudflare.Stream.Player.Hook.time, "iframe[" + Cloudflare.Stream.Player.Hook.player + "]",
                Cloudflare.Stream.Player.Script.percent + "=",
            ] {
                #expect(script.contains("\"" + name + "\""), "\(name)")
            }
            #expect(script.contains("/^" + Cloudflare.Stream.Player.Script.hash + #"(\d+)$/"#))
            #expect(script.contains("\"timeupdate\""))
        }
    }
#endif
