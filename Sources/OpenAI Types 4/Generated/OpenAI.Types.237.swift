public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputAudioFileParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputAudioFileParam.TypeValue
        public var fileId: String
        public var format: OpenAI.BetaInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(fileId: String, format: OpenAI.BetaInputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(type: OpenAI.BetaInputAudioFileParam.TypeValue, fileId: String, format: OpenAI.BetaInputAudioFormat?, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?) {
            self.type = type
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputAudioFileParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputAudioFileParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
