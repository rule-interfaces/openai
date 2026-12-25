public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputVideoReference: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: OpenAI.BetaInputVideoReference.Execution
        public var videoId: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(
            type: String,
            execution: OpenAI.BetaInputVideoReference.Execution,
            videoId: String? = nil,
            fileId: String? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil
        ) {
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputVideoReference {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoDimensions: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64

        public init(width: Int64, height: Int64) {
            self.width = width
            self.height = height
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoCrop: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64
        public var x: Int64
        public var y: Int64

        public init(width: Int64, height: Int64, x: Int64, y: Int64) {
            self.width = width
            self.height = height
            self.x = x
            self.y = y
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoFrame: Hashable, Sendable, JSON.Coded {
        public var timestampSeconds: Double
        public var imageUrl: String?

        public init(timestampSeconds: Double, imageUrl: String? = nil) {
            self.timestampSeconds = timestampSeconds
            self.imageUrl = imageUrl
        }
    }
}
