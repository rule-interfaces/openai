public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClientVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: String
        public var videoId: String
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(type: String, execution: String, videoId: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaHostedVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: String
        public var fileId: String
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(type: String, execution: String, fileId: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.type = type
            self.execution = execution
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoDimensionsParam: Hashable, Sendable, JSON.Coded {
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
    public struct BetaVideoCropParam: Hashable, Sendable, JSON.Coded {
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
    public struct BetaVideoFrameParam: Hashable, Sendable, JSON.Coded {
        public var timestampSeconds: Double
        public var imageUrl: String

        public init(timestampSeconds: Double, imageUrl: String) {
            self.timestampSeconds = timestampSeconds
            self.imageUrl = imageUrl
        }
    }
}
