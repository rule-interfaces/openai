import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInitialInputTextContentPartParam: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAI.LiveInitialInputTextContentPartParam.TypeValue.inputText)
        public let type: OpenAI.LiveInitialInputTextContentPartParam.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .inputText
        }

        private init(type: OpenAI.LiveInitialInputTextContentPartParam.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.LiveInitialInputTextContentPartParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveInitialInputTextContentPartParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
