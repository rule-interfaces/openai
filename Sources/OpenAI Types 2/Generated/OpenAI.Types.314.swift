public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormatParamText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TextFormatParamText.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenAI.TextFormatParamText.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.TextFormatParamText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TextFormatParamText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
