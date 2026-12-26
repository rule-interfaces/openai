public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalItemContentOutputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EvalItemContentOutputText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .outputText
        }

        private init(type: OpenAI.EvalItemContentOutputText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.EvalItemContentOutputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EvalItemContentOutputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}
