public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyPressAction: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.KeyPressAction.TypeValue
        public var keys: [String]

        public init(keys: [String]) {
            self.keys = keys
            self.type = .keypress
        }

        private init(type: OpenAI.KeyPressAction.TypeValue, keys: [String]) {
            self.type = type
            self.keys = keys
        }
    }
}

extension OpenAI.KeyPressAction.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.KeyPressAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case keypress
    }
}
