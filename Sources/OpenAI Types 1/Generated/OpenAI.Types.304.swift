public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentResourceNone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentEnvironmentResourceNone.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenAI.AgentEnvironmentResourceNone.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AgentEnvironmentResourceNone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentEnvironmentResourceNone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
