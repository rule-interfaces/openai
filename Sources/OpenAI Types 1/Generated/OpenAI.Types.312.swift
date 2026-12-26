public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSummaryTextContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaSummaryTextContent.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .summaryText
        }

        private init(type: OpenAI.BetaSummaryTextContent.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.BetaSummaryTextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaSummaryTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summaryText = "summary_text"
    }
}
