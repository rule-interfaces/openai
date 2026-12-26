public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputContentParamInputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputContentParamInputText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .inputText
        }

        private init(type: OpenAI.InputContentParamInputText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.InputContentParamInputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputContentParamInputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
