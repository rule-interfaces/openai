public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaKeyPressAction: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaKeyPressAction.TypeValue
        public var keys: [String]

        public init(keys: [String]) {
            self.keys = keys
            self.type = .keypress
        }

        private init(type: OpenAI.BetaKeyPressAction.TypeValue, keys: [String]) {
            self.type = type
            self.keys = keys
        }
    }
}

extension OpenAI.BetaKeyPressAction.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaKeyPressAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keypress
    }
}
