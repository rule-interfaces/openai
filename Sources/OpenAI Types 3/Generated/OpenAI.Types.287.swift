public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputAudioContent.TypeValue
        public var audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?
        public var format: OpenAI.ReturnedInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fileId: String? = nil,
            format: OpenAI.ReturnedInputAudioFormat? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil
        ) {
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.InputAudioContent.TypeValue,
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?,
            format: OpenAI.ReturnedInputAudioFormat?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?
        ) {
            self.type = type
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputAudioContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputAudioContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
