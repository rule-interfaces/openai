public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolAudioContent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var audioUrl: String?
        public var fileId: String?
        public var format: OpenAI.BetaReturnedInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(
            type: String,
            audioUrl: String? = nil,
            fileId: String? = nil,
            format: OpenAI.BetaReturnedInputAudioFormat? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil
        ) {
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
    public struct BetaPersistentReasoning: Hashable, Sendable, JSON.Coded {
        public var deadline: String

        public init(deadline: String) {
            self.deadline = deadline
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenOutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var imageTokens: Int64
        public var textTokens: Int64

        public init(imageTokens: Int64, textTokens: Int64) {
            self.imageTokens = imageTokens
            self.textTokens = textTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenInputUsageDetails: Hashable, Sendable, JSON.Coded {
        public var textTokens: Int64
        public var imageTokens: Int64

        public init(textTokens: Int64, imageTokens: Int64) {
            self.textTokens = textTokens
            self.imageTokens = imageTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCachedUsageDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTextTokens: Int64
        public var cachedImageTokens: Int64

        public init(cachedTextTokens: Int64, cachedImageTokens: Int64) {
            self.cachedTextTokens = cachedTextTokens
            self.cachedImageTokens = cachedImageTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistentReasoning: Hashable, Sendable, JSON.Coded {
        public var deadline: String

        public init(deadline: String) {
            self.deadline = deadline
        }
    }
}
