public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentResourceInputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageContentResourceInputText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .inputText
        }

        private init(type: OpenAI.MessageContentResourceInputText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.MessageContentResourceInputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageContentResourceInputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputText = "input_text"
    }
}
