public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputContentResourceInputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.InputContentResourceInputText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .inputText
        }

        private init(type: OpenAI.InputContentResourceInputText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.InputContentResourceInputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.InputContentResourceInputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
