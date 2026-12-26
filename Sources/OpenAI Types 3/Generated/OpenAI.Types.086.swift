public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputTextContentParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputTextContentParam.TypeValue
        public var text: String
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?

        public init(text: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam? = nil) {
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputText
        }

        private init(type: OpenAI.BetaInputTextContentParam.TypeValue, text: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointParam?) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputTextContentParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputTextContentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
