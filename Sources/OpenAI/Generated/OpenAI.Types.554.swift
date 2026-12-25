public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoAudio: Hashable, Sendable, JSON.Coded {
        public var startSeconds: Double
        public var audioUrl: String?

        public init(startSeconds: Double, audioUrl: String? = nil) {
            self.startSeconds = startSeconds
            self.audioUrl = audioUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var audioUrl: String?
        public var fileId: String?
        public var format: OpenAI.ReturnedInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(type: String, audioUrl: String? = nil, fileId: String? = nil, format: OpenAI.ReturnedInputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.type = type
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputVideoReference: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: OpenAI.InputVideoReference.Execution
        public var videoId: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(type: String, execution: OpenAI.InputVideoReference.Execution, videoId: String? = nil, fileId: String? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputVideoReference {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case client
        case server
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "client": .client
                case "server": .server
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .client: "client"
            case .server: "server"
            case .other(let value): value
            }
        }
    }
}
