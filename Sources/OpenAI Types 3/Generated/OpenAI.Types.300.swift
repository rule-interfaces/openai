public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClientVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaClientVideoReferenceParam.TypeValue
        public let execution: OpenAI.BetaClientVideoReferenceParam.Execution
        public var videoId: String
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(videoId: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.videoId = videoId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputVideoReference
            self.execution = .client
        }

        private init(
            type: OpenAI.BetaClientVideoReferenceParam.TypeValue,
            execution: OpenAI.BetaClientVideoReferenceParam.Execution,
            videoId: String,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?
        ) {
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaClientVideoReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaClientVideoReferenceParam.Execution {
    public var description: String { rawValue }
}

extension OpenAI.BetaClientVideoReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideoReference = "input_video_reference"
    }
}

extension OpenAI.BetaClientVideoReferenceParam {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}
