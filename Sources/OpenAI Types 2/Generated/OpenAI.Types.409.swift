public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageContentResourceOutputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MessageContentResourceOutputText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .outputText
        }

        private init(type: OpenAI.MessageContentResourceOutputText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.MessageContentResourceOutputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MessageContentResourceOutputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}
