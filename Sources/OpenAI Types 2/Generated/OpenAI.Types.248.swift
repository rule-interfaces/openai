public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamAutomations: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolConfigParamAutomations.TypeValue

        public init() {
            self.type = .automations
        }

        private init(type: OpenAI.PersistedAgentToolConfigParamAutomations.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.PersistedAgentToolConfigParamAutomations.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolConfigParamAutomations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automations
    }
}
