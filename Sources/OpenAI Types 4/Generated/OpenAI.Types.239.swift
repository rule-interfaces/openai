public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioFileParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputAudioFileParam.TypeValue
        public var fileId: String
        public var format: OpenAI.InputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(fileId: String, format: OpenAI.InputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(type: OpenAI.InputAudioFileParam.TypeValue, fileId: String, format: OpenAI.InputAudioFormat?, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?) {
            self.type = type
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputAudioFileParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputAudioFileParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
