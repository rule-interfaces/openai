public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceCustom: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ToolChoiceCustom.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .custom
        }

        private init(type: OpenAI.ToolChoiceCustom.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.ToolChoiceCustom.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolChoiceCustom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
