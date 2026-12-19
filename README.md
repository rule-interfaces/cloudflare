# cloudflare

Use this package when a program keeps videos in Cloudflare Stream or images in Cloudflare Images through Cloudflare's API v4, and you want each call as one typed value. `Cloudflare.API` is the root of the interfaces: `stream` is the contract `Cloudflare.Stream.API` with `copy`, `details`, `edit` and `list`, and `images` is `Cloudflare.Images.API` with `list` and `upload`. Every call names the account it acts on, because Cloudflare puts the account in the path. A call anywhere in Cloudflare is one value, such as `.stream(.details(account: "a1", id: "v1"))`, and `Cloudflare.API.router` prints it as a request and reads the request back. The root is built with an API token: `Cloudflare.API(over: try Cloudflare.client(token: token, over: transport))` from the product `Cloudflare HTTP Client` with the trait `HTTPClient`. Values have no `.API` level in their type paths: `Cloudflare.Stream.Video`, `Cloudflare.Stream.Edit`, `Cloudflare.Images.Image`, `Cloudflare.Images.Upload`, `Cloudflare.Failure`. `Cloudflare Test Support` holds invented values, implementations that answer in memory, the served fake and the laws as functions.

## What is written, and what follows

- Per operation, the requirement in the `@Interface` protocol and one typed route, `static var route: HTTP.Route<Input>`, as an extension of the operation's symbol (`Cloudflare.Stream.API.Details`): a method, fixed segments, and one part per parameter in the order of the parameters.
- Per type, its coders by the macros `@Coded` of json and `@Form` of form, with Cloudflare's names as `@Named` keys. Stream's keys are camel case (`allowedOrigins`); the keys of its public details are snake case (`share_link`). An identifier is a `RawRepresentable` string. `meta` holds any JSON value.
- Once for the vendor, `Cloudflare.Failure` as an `HTTP.Failure`, the reply `Cloudflare.envelope(_:)` that reads the `result` member of Cloudflare's v4 envelope, and `Cloudflare.client(token:over:)`: the origin and the bearer token.
- Every other thing follows: the router of every call (`extension Cloudflare.API: HTTP.Interface {}`), the client from a send function or a transport, `HTTP.answer(request, with: implementation)` for a server or a fake, and the test doubles of interface.

## Laws

- `Cloudflare.API.router` prints `copy(account:_:)` as `POST /client/v4/accounts/{account}/stream/copy` with the address and the optional members as JSON, `details(account:id:)` as `GET /client/v4/accounts/{account}/stream/{id}`, `edit(account:id:_:)` as `POST` to the same path with only the members it changes, and `list(account:_:)` as `GET /client/v4/accounts/{account}/stream` with `asc`, `limit`, `search` and `creator` as the query. It prints the images' `list(account:_:)` as `GET /client/v4/accounts/{account}/images/v1` with `page` and `per_page`, and `upload(account:_:)` as `POST` to the same path with a `multipart/form-data` body of `url` or `file`, and `id`, `creator` and `metadata` as JSON text. It reads each such request back as the same call. Each route has a test of its printed request.
- An answer with a status from 400 to 599 is `Cloudflare.Failure.refused` with Cloudflare's errors and the status, and with no errors when its body holds none. An answer from 200 to 299 is refused too when its `success` is `false`. Any other answer is the `result` member of the envelope. An answer that cannot be read is `unreadable`, and a send that throws is `unreachable`. Only a refusal can be written by an answer, as `{"success": false, "errors": [{"code", "message"}]}`.
- The list of images has no count and no cursor: a page with fewer images than `per_page` is the last. Cloudflare's lowest `per_page` is 10. The list of videos is not paged by number: Cloudflare pages it by the time a video was made.
- `edit` replaces `meta` whole. A program that adds one member reads the video first and sends the members merged.
- `Cloudflare.client(token:over:)` resolves each target against `https://api.cloudflare.com` and sets `Authorization: Bearer` and the token. It throws when the token cannot be a field value.
- In `Cloudflare Test Support`, `Cloudflare.API.served(_:)` is a function from a request to a response that answers with an implementation, `Cloudflare.API.holding(_:_:account:)` answers in memory for one account, and `Cloudflare.API.Laws.reads(_:)` and `Cloudflare.API.Laws.answers(_:_:at:as:)` call http-router's laws `HTTP.Law.reads` and `HTTP.Law.answers` with Cloudflare's root.

## The Stream player

`Cloudflare.Stream.Player` is one video in Cloudflare's Stream player: the account's customer subdomain, the video, a start second, a poster, an ad address and autoplay. `address()` gives the iframe's address as Cloudflare documents it: `https://{subdomain}.cloudflarestream.com/{video}/iframe`, with `autoplay=true`, `poster`, `startTime` and `ad-url` as the query, the addresses percent-encoded. It throws when the subdomain is not one host label or the video is empty. A start of zero is left out.

The product `Cloudflare HTML`, with the trait `HTML`, puts the player on a page over html:

- `Cloudflare.Stream.Player.View(player, title:progress:)` is the iframe, with the hook `data-stream-player` and, when `progress` is given, `data-stream-player-progress` with that address.
- `Cloudflare.Stream.Player.SDK()` is the script element of Cloudflare's player SDK, `https://embed.cloudflarestream.com/embed/sdk.latest.js`.
- `Cloudflare.Stream.Player.Hook` holds the names of the hooks, and `Cloudflare.Stream.Player.Script.source` the script: `HTML.script { Cloudflare.Stream.Player.Script.source }`.

A page puts the players, then the SDK once, then the script. The script drives each iframe with the hook `data-stream-player`:

- On `timeupdate` it POSTs `percent=<n>` as a form to the progress address, each time the rounded percent watched changes.
- On load, a hash `#t<seconds>` sets the time of the first player.
- A click on a link with `data-stream-player-time="<seconds>"` sets the time of the first player and plays it. It stops the link only while that player is in view; otherwise the link goes where it points, for example to the player.
