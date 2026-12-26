public import Form
public import Form_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Form(keys: .snake, arrays: .repeated)
    public struct ToolChoiceFunctionForm: Hashable, Sendable, Form.Coded {
        public let type: OpenAI.ToolChoiceFunctionForm.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .function
        }

        private init(type: OpenAI.ToolChoiceFunctionForm.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.ToolChoiceFunctionForm.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolChoiceFunctionForm {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case function
    }
}
