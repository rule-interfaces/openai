public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryTextContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SummaryTextContent.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .summaryText
        }

        private init(type: OpenAI.SummaryTextContent.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.SummaryTextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SummaryTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summaryText = "summary_text"
    }
}
