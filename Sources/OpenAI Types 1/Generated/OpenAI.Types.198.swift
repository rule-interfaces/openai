public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentEnvironmentParamNone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentEnvironmentParamNone.TypeValue

        public init() {
            self.type = .none
        }

        private init(type: OpenAI.AgentEnvironmentParamNone.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AgentEnvironmentParamNone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentEnvironmentParamNone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
