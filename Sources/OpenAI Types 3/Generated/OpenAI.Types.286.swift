public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputVideoReference: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputVideoReference.TypeValue
        public var execution: OpenAI.BetaInputVideoReference.Execution
        public var videoId: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(execution: OpenAI.BetaInputVideoReference.Execution, videoId: String? = nil, fileId: String? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil) {
            self.execution = execution
            self.videoId = videoId
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputVideoReference
        }

        private init(
            type: OpenAI.BetaInputVideoReference.TypeValue,
            execution: OpenAI.BetaInputVideoReference.Execution,
            videoId: String?,
            fileId: String?,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?
        ) {
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputVideoReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputVideoReference.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "server": .server
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .server: "server"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaInputVideoReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideoReference = "input_video_reference"
    }
}

extension OpenAI.BetaInputVideoReference {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}
