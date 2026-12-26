public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryTextResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SummaryTextResource.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .summaryText
        }

        private init(type: OpenAI.SummaryTextResource.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.SummaryTextResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SummaryTextResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summaryText = "summary_text"
    }
}
