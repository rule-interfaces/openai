public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextContent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TextContent.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: OpenAI.TextContent.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.TextContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
