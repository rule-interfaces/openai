public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTextContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaTextContent.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: OpenAI.BetaTextContent.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.BetaTextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
