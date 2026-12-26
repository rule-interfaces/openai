public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceAutomations: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolResourceAutomations.TypeValue

        public init() {
            self.type = .automations
        }

        private init(type: OpenAI.PersistedAgentToolResourceAutomations.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.PersistedAgentToolResourceAutomations.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolResourceAutomations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automations
    }
}
