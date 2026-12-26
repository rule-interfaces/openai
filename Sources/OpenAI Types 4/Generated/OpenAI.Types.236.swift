public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputAudioUrlParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputAudioUrlParam.TypeValue
        public var audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var format: OpenAI.BetaInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, format: OpenAI.BetaInputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.BetaInputAudioUrlParam.TypeValue,
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            format: OpenAI.BetaInputAudioFormat?,
            promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?
        ) {
            self.type = type
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputAudioUrlParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputAudioUrlParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
