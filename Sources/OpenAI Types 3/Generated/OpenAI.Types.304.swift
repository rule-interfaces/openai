public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedVideoReferenceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedVideoReferenceParam.TypeValue
        public let execution: OpenAI.HostedVideoReferenceParam.Execution
        public var fileId: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(fileId: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputVideoReference
            self.execution = .server
        }

        private init(
            type: OpenAI.HostedVideoReferenceParam.TypeValue,
            execution: OpenAI.HostedVideoReferenceParam.Execution,
            fileId: String,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        ) {
            self.type = type
            self.execution = execution
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.HostedVideoReferenceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedVideoReferenceParam.Execution {
    public var description: String { rawValue }
}

extension OpenAI.HostedVideoReferenceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideoReference = "input_video_reference"
    }
}

extension OpenAI.HostedVideoReferenceParam {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case server
    }
}
