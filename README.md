# cloudflare

Cloudflare's API v4 as one typed interface: Stream and Images, each call one value, printed as a request and read back.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/cloudflare", branch: "main")`
- `.product(name: "Cloudflare", package: "cloudflare")`
- `.product(name: "Cloudflare HTTP Client", package: "cloudflare")`
- `.product(name: "Cloudflare HTML", package: "cloudflare")`, which needs `traits: ["HTML"]` on the `.package` line
- `.product(name: "Cloudflare Test Support", package: "cloudflare")`

## Products

- `Cloudflare` (library)
- `Cloudflare HTTP Client` (library)
- `Cloudflare HTML` (library)
- `Cloudflare Test Support` (library)

## Traits

- `HTTPClient`
- `HTML`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Cloudflare

- `Cloudflare` (enum)
- `Cloudflare.API` (struct)
- `Cloudflare.API.Interface` (protocol)
- `Cloudflare.Account` (struct)
- `Cloudflare.Envelope` (typealias)
- `Cloudflare.Error` (struct)
- `Cloudflare.Error.Envelope` (struct)
- `Cloudflare.Failure` (enum)
- `Cloudflare.Failure.Refusal` (struct)
- `Cloudflare.Failure.Refusal.Body` (typealias)
- `Cloudflare.Failure.Refusal.Buffer` (typealias)
- `Cloudflare.Failure.Refusal.Failure` (typealias)
- `Cloudflare.Failure.Refusal.Input` (typealias)
- `Cloudflare.Failure.Refusal.Output` (typealias)
- `Cloudflare.Images` (enum)
- `Cloudflare.Images.API` (struct)
- `Cloudflare.Images.API.Interface` (protocol)
- `Cloudflare.Images.Image` (struct)
- `Cloudflare.Images.Image.ID` (struct)
- `Cloudflare.Images.List` (struct)
- `Cloudflare.Images.Page` (struct)
- `Cloudflare.Images.Upload` (struct)
- `Cloudflare.Stream` (enum)
- `Cloudflare.Stream.API` (struct)
- `Cloudflare.Stream.API.Interface` (protocol)
- `Cloudflare.Stream.Copy` (struct)
- `Cloudflare.Stream.Edit` (struct)
- `Cloudflare.Stream.Order` (enum)
- `Cloudflare.Stream.Player` (struct)
- `Cloudflare.Stream.Query` (struct)
- `Cloudflare.Stream.Video` (struct)
- `Cloudflare.Stream.Video.Details` (struct)
- `Cloudflare.Stream.Video.ID` (struct)

### Cloudflare_HTML

- `Cloudflare.Stream.Player.Hook` (enum)
- `Cloudflare.Stream.Player.SDK` (struct)
- `Cloudflare.Stream.Player.Script` (enum)
- `Cloudflare.Stream.Player.View` (struct)

### Cloudflare_Test_Support

- `Cloudflare.API.Laws` (enum)

## Operations

### `Cloudflare.Images.API`

- `list(account:_:)`: `GET /`
- `upload(account:_:)`: `POST /`

### `Cloudflare.Stream.API`

- `copy(account:_:)`: `POST /`
- `details(account:id:)`: `GET /`
- `edit(account:id:_:)`: `POST /`
- `list(account:_:)`: `GET /`

## Laws

- `Cloudflare.API.Laws.answers(_:_:at:as:)`
- `Cloudflare.API.Laws.reads(_:)`
