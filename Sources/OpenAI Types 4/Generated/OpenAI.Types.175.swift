public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolAudioContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ToolAudioContent.TypeValue
        public var audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var fileId: String?
        public var format: OpenAI.ReturnedInputAudioFormat?
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?

        public init(
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fileId: String? = nil,
            format: OpenAI.ReturnedInputAudioFormat? = nil,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam? = nil
        ) {
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputAudio
        }

        private init(
            type: OpenAI.ToolAudioContent.TypeValue,
            audioUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            fileId: String?,
            format: OpenAI.ReturnedInputAudioFormat?,
            promptCacheBreakpoint: OpenAI.PromptCacheBreakpointParam?
        ) {
            self.type = type
            self.audioUrl = audioUrl
            self.fileId = fileId
            self.format = format
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.ToolAudioContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolAudioContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
