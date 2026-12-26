public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceAutomations: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolResourceAutomations.TypeValue

        public init() {
            self.type = .automations
        }

        private init(type: OpenAI.AgentToolResourceAutomations.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AgentToolResourceAutomations.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolResourceAutomations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automations
    }
}
