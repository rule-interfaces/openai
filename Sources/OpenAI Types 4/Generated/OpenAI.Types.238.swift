public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioUrlParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputAudioUrlParam.TypeValue
        public var audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var format: OpenAI.InputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, format: OpenAI.InputAudioFormat? = nil, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil) {
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.InputAudioUrlParam.TypeValue,
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            format: OpenAI.InputAudioFormat?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        ) {
            self.type = type
            self.audioUrl = audioUrl
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputAudioUrlParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputAudioUrlParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
