public import JSON
public import JSON_Macros

extension OpenAI {
    public enum BetaOutputMessageContent: Hashable, Sendable, JSON.Coded {
        indirect case betaOutputTextContent(OpenAI.BetaOutputTextContent)
        indirect case betaRefusalContent(OpenAI.BetaRefusalContent)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("output_text") { return .betaOutputTextContent(try OpenAI.BetaOutputTextContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("refusal") { return .betaRefusalContent(try OpenAI.BetaRefusalContent.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaOutputTextContent(let value): try OpenAI.BetaOutputTextContent.coder.json(value)
                    case .betaRefusalContent(let value): try OpenAI.BetaRefusalContent.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoFrameOptions: Hashable, Sendable, JSON.Coded {
        public var fps: Double
        public var size: OpenAI.BetaVideoDimensions?
        public var crop: OpenAI.BetaVideoCrop?

        public init(fps: Double, size: OpenAI.BetaVideoDimensions? = nil, crop: OpenAI.BetaVideoCrop? = nil) {
            self.fps = fps
            self.size = size
            self.crop = crop
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMetadata: Hashable, Sendable, JSON.Coded {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoMedia: Hashable, Sendable, JSON.Coded {
        public var frames: [OpenAI.BetaVideoFrame]?
        public var audio: OpenAI.BetaVideoAudio?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(frames: [OpenAI.BetaVideoFrame]? = nil, audio: OpenAI.BetaVideoAudio? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil) {
            self.frames = frames
            self.audio = audio
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}
