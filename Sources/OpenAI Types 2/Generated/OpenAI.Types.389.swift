public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormatResourceText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TextFormatResourceText.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenAI.TextFormatResourceText.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.TextFormatResourceText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TextFormatResourceText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
