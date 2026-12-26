public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ClientVideoReferenceParam.TypeValue
        public let execution: OpenAI.ClientVideoReferenceParam.Execution
        public var videoId: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(videoId: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.videoId = videoId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputVideoReference
            self.execution = .client
        }

        private init(
            type: OpenAI.ClientVideoReferenceParam.TypeValue,
            execution: OpenAI.ClientVideoReferenceParam.Execution,
            videoId: String,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        ) {
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ClientVideoReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ClientVideoReferenceParam.Execution {
    public var description: String { rawValue }
}

extension OpenAI.ClientVideoReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideoReference = "input_video_reference"
    }
}

extension OpenAI.ClientVideoReferenceParam {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}
