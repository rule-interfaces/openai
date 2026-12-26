public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolChoiceCustom: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolChoiceCustom.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .custom
        }

        private init(type: OpenAI.BetaToolChoiceCustom.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.BetaToolChoiceCustom.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolChoiceCustom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
