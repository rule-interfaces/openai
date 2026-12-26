public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputAudioContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputAudioContent.TypeValue
        public var audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?
        public var format: OpenAI.BetaReturnedInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fileId: String? = nil,
            format: OpenAI.BetaReturnedInputAudioFormat? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil
        ) {
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.BetaInputAudioContent.TypeValue,
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?,
            format: OpenAI.BetaReturnedInputAudioFormat?,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?
        ) {
            self.type = type
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputAudioContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputAudioContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
