public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionRequestMessageContentPartAudio: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ChatCompletionRequestMessageContentPartAudio.TypeValue
        public var inputAudio: OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(inputAudio: OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.inputAudio = inputAudio
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.ChatCompletionRequestMessageContentPartAudio.TypeValue,
            inputAudio: OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        ) {
            self.type = type
            self.inputAudio = inputAudio
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wav": .wav
            case "mp3": .mp3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wav: "wav"
        case .mp3: "mp3"
        case .other(let value): value
        }
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartAudio.InputAudio {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wav
        case mp3
        case other(String)
    }
}

extension OpenAI.ChatCompletionRequestMessageContentPartAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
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
