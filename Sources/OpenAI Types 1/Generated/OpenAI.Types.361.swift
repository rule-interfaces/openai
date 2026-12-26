public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DecisionInputText.TypeValue
        public var text: String
        public var promptCacheBreakpoint: OpenAI.DecisionInputText.PromptCacheBreakpoint?

        public init(text: String, promptCacheBreakpoint: OpenAI.DecisionInputText.PromptCacheBreakpoint? = nil) {
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputText
        }

        private init(type: OpenAI.DecisionInputText.TypeValue, text: String, promptCacheBreakpoint: OpenAI.DecisionInputText.PromptCacheBreakpoint?) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.DecisionInputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputText.PromptCacheBreakpoint.Mode {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputText.PromptCacheBreakpoint {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case explicit
    }
}

extension OpenAI.DecisionInputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}

extension OpenAI.DecisionInputText {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheBreakpoint: Hashable, Sendable, JSON.Coded {
        public let mode: OpenAI.DecisionInputText.PromptCacheBreakpoint.Mode

        public init() {
            self.mode = .explicit
        }

        private init(mode: OpenAI.DecisionInputText.PromptCacheBreakpoint.Mode) {
            self.mode = mode
        }
    }
}
