public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartFile: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionRequestMessageContentPartFile.TypeValue
        public var file: OpenAI.ChatCompletionRequestMessageContentPartFile.File
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(file: OpenAI.ChatCompletionRequestMessageContentPartFile.File, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.file = file
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .file
        }

        private init(
            type: OpenAI.ChatCompletionRequestMessageContentPartFile.TypeValue,
            file: OpenAI.ChatCompletionRequestMessageContentPartFile.File,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        ) {
            self.type = type
            self.file = file
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartFile.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestMessageContentPartFile {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartFile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var filename: String?
        public var fileData: String?
        public var fileId: String?

        public init(filename: String? = nil, fileData: String? = nil, fileId: String? = nil) {
            self.filename = filename
            self.fileData = fileData
            self.fileId = fileId
        }
    }
}
