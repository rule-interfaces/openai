public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputOutputText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DecisionInputOutputText.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .outputText
        }

        private init(type: OpenAI.DecisionInputOutputText.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.DecisionInputOutputText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputOutputText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outputText = "output_text"
    }
}
