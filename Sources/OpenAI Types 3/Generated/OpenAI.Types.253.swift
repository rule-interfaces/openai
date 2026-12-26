public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolAudioContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolAudioContent.TypeValue
        public var audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?
        public var format: OpenAI.BetaReturnedInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fileId: String? = nil,
            format: OpenAI.BetaReturnedInputAudioFormat? = nil,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil
        ) {
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.BetaToolAudioContent.TypeValue,
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?,
            format: OpenAI.BetaReturnedInputAudioFormat?,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?
        ) {
            self.type = type
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaToolAudioContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolAudioContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
