public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolChoiceFunction: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolChoiceFunction.TypeValue
        public var name: String

        public init(name: String) {
            self.name = name
            self.type = .function
        }

        private init(type: OpenAI.BetaToolChoiceFunction.TypeValue, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.BetaToolChoiceFunction.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolChoiceFunction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
