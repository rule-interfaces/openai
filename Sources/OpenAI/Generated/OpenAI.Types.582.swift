public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioUrlParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var audioUrl: String
        public var format: OpenAI.InputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, audioUrl: String, format: OpenAI.InputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioFileParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileId: String
        public var format: OpenAI.InputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, fileId: String, format: OpenAI.InputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: String
        public var videoId: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, execution: String, videoId: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: String
        public var fileId: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, execution: String, fileId: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.execution = execution
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}
