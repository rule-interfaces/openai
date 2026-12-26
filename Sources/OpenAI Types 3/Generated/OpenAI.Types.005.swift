public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaInputTextContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaInputTextContent.TypeValue
        public var text: String
        public var promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?

        public init(text: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig? = nil) {
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputText
        }

        private init(type: OpenAI.BetaInputTextContent.TypeValue, text: String, promptCacheBreakpoint: OpenAI.BetaPromptCacheBreakpointConfig?) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.BetaInputTextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaInputTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
