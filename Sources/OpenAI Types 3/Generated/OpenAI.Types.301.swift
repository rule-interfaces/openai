public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaHostedVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaHostedVideoReferenceParam.TypeValue
        public let execution: OpenAI.BetaHostedVideoReferenceParam.Execution
        public var fileId: String
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(fileId: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputVideoReference
            self.execution = .server
        }

        private init(
            type: OpenAI.BetaHostedVideoReferenceParam.TypeValue,
            execution: OpenAI.BetaHostedVideoReferenceParam.Execution,
            fileId: String,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?
        ) {
            self.type = type
            self.execution = execution
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaHostedVideoReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaHostedVideoReferenceParam.Execution {
    public var description: String { rawValue }
}

extension OpenAI.BetaHostedVideoReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideoReference = "input_video_reference"
    }
}

extension OpenAI.BetaHostedVideoReferenceParam {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case server
    }
}
