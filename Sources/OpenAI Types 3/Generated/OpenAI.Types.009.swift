public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputTextContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputTextContent.TypeValue
        public var text: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?

        public init(text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig? = nil) {
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputText
        }

        private init(type: OpenAI.InputTextContent.TypeValue, text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfig?) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputTextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
