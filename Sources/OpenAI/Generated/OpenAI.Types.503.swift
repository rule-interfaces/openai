public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartAudio: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var inputAudio: OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, inputAudio: OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.inputAudio = inputAudio
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case wav
        case mp3
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "wav": .wav
                case "mp3": .mp3
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .wav: "wav"
            case .mp3: "mp3"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartAudio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio.Format

        public init(data: String, format: OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio.Format) {
            self.data = data
            self.format = format
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartFile: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var file: OpenAI.ChatCompletionRequestMessageContentPartFile.File
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(type: String, file: OpenAI.ChatCompletionRequestMessageContentPartFile.File, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.type = type
            self.file = file
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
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
