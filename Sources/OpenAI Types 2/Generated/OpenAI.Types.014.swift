public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseFormatText.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenAI.ResponseFormatText.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ResponseFormatText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseFormatText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
