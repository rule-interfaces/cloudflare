public import Cloudflare
import IETF_RFC_9110

extension Cloudflare.Stream.API {
    public static func holding(_ videos: [Cloudflare.Stream.Video], account: Cloudflare.Account) -> Self {
        @Sendable func find(_ asked: Cloudflare.Account, _ id: Cloudflare.Stream.Video.ID) throws(Cloudflare.Failure) -> Cloudflare.Stream.Video {
            guard asked == account else { throw .unknown }
            guard let video = videos.first(where: { $0.id == id }) else { throw .missing }
            return video
        }
        return Self(
            copy: { input throws(Cloudflare.Failure) in
                guard input.account == account else { throw .unknown }
                return Cloudflare.Stream.Video(
                    id: Cloudflare.Stream.Video.ID(rawValue: "v\(videos.count + 1)"),
                    origins: input.copy.origins ?? [],
                    meta: input.copy.meta ?? [:],
                    details: nil,
                    size: nil,
                    duration: nil,
                    ready: false,
                    thumbnail: input.copy.thumbnail
                )
            },
            details: { input throws(Cloudflare.Failure) in try find(input.account, input.id) },
            edit: { input throws(Cloudflare.Failure) in
                var video = try find(input.account, input.id)
                video.origins = input.edit.origins ?? video.origins
                video.meta = input.edit.meta ?? video.meta
                video.details = input.edit.details ?? video.details
                video.thumbnail = input.edit.thumbnail ?? video.thumbnail
                return video
            },
            list: { input throws(Cloudflare.Failure) in
                guard input.account == account else { throw .unknown }
                return input.query.order == .ascending ? videos : videos.reversed()
            }
        )
    }
}
