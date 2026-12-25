public import JSON
public import JSON_Macros

extension OpenAI {
    public enum BetaVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        indirect case betaClientVideoReferenceParam(OpenAI.BetaClientVideoReferenceParam)
        indirect case betaHostedVideoReferenceParam(OpenAI.BetaHostedVideoReferenceParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_video_reference") && json["execution"] == .string("client") {
                        return .betaClientVideoReferenceParam(try OpenAI.BetaClientVideoReferenceParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("input_video_reference") && json["execution"] == .string("server") {
                        return .betaHostedVideoReferenceParam(try OpenAI.BetaHostedVideoReferenceParam.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaClientVideoReferenceParam(let value): try OpenAI.BetaClientVideoReferenceParam.coder.json(value)
                    case .betaHostedVideoReferenceParam(let value): try OpenAI.BetaHostedVideoReferenceParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoFrameOptionsParam: Hashable, Sendable, JSON.Coded {
        public var fps: Double
        public var size: OpenAI.BetaVideoDimensionsParam?
        public var crop: OpenAI.BetaVideoCropParam?

        public init(fps: Double, size: OpenAI.BetaVideoDimensionsParam? = nil, crop: OpenAI.BetaVideoCropParam? = nil) {
            self.fps = fps
            self.size = size
            self.crop = crop
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMetadataParam: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64
        public var durationSeconds: Double
        public var hasAudio: Bool
        public var sourceFps: Double?

        public init(width: Int64, height: Int64, durationSeconds: Double, hasAudio: Bool, sourceFps: Double? = nil) {
            self.width = width
            self.height = height
            self.durationSeconds = durationSeconds
            self.hasAudio = hasAudio
            self.sourceFps = sourceFps
        }
    }
}
