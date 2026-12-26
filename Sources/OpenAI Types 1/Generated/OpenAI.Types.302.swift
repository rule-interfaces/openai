public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResourceNone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.EnvironmentResourceNone.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenAI.EnvironmentResourceNone.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.EnvironmentResourceNone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.EnvironmentResourceNone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
