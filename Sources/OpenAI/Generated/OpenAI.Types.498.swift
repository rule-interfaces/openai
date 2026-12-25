public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoMetadata: Hashable, Sendable, JSON.Coded {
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
    public struct VideoMedia: Hashable, Sendable, JSON.Coded {
        public var frames: [OpenAI.VideoFrame]?
        public var audio: OpenAI.VideoAudio?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(frames: [OpenAI.VideoFrame]? = nil, audio: OpenAI.VideoAudio? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.frames = frames
            self.audio = audio
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaEncryptedContentParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var encryptedContent: String

        public init(type: String, encryptedContent: String) {
            self.type = type
            self.encryptedContent = encryptedContent
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaOutputTextContentParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String
        public var annotations: [OpenAI.BetaOutputTextContentParam.Annotations]?

        public init(type: String, text: String, annotations: [OpenAI.BetaOutputTextContentParam.Annotations]? = nil) {
            self.type = type
            self.text = text
            self.annotations = annotations
        }
    }
}

extension OpenAI.BetaOutputTextContentParam {
    public enum Annotations: Hashable, Sendable, JSON.Coded {
        indirect case betaFileCitationParam(OpenAI.BetaFileCitationParam)
        indirect case betaUrlCitationParam(OpenAI.BetaUrlCitationParam)
        indirect case betaContainerFileCitationParam(OpenAI.BetaContainerFileCitationParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("container_file_citation") { return .betaContainerFileCitationParam(try OpenAI.BetaContainerFileCitationParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("url_citation") { return .betaUrlCitationParam(try OpenAI.BetaUrlCitationParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("file_citation") { return .betaFileCitationParam(try OpenAI.BetaFileCitationParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaFileCitationParam(let value): try OpenAI.BetaFileCitationParam.coder.json(value)
                    case .betaUrlCitationParam(let value): try OpenAI.BetaUrlCitationParam.coder.json(value)
                    case .betaContainerFileCitationParam(let value): try OpenAI.BetaContainerFileCitationParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
