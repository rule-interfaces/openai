public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputVideoReference: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputVideoReference.TypeValue
        public var execution: OpenAI.InputVideoReference.Execution
        public var videoId: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(execution: OpenAI.InputVideoReference.Execution, videoId: String? = nil, fileId: String? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.execution = execution
            self.videoId = videoId
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputVideoReference
        }

        private init(
            type: OpenAI.InputVideoReference.TypeValue,
            execution: OpenAI.InputVideoReference.Execution,
            videoId: String?,
            fileId: String?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?
        ) {
            self.type = type
            self.execution = execution
            self.videoId = videoId
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputVideoReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputVideoReference.Execution {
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

extension OpenAI.InputVideoReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideoReference = "input_video_reference"
    }
}

extension OpenAI.InputVideoReference {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}
