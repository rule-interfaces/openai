public import Form
public import Form_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct InputTextContentForm: Hashable, Sendable, Form.Coded {
        public let type: OpenAI.InputTextContentForm.TypeValue
        public var text: String
        public var promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm?

        public init(text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm? = nil) {
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputText
        }

        private init(type: OpenAI.InputTextContentForm.TypeValue, text: String, promptCacheBreakpoint: OpenAI.PromptCacheBreakpointConfigForm?) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.InputTextContentForm.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputTextContentForm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
