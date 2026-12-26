public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamAutomations: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolConfigParamAutomations.TypeValue

        public init() {
            self.type = .automations
        }

        private init(type: OpenAI.AgentToolConfigParamAutomations.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AgentToolConfigParamAutomations.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolConfigParamAutomations {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case automations
    }
}
