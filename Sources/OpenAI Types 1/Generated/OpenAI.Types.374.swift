public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceProgrammaticToolCalling: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolResourceProgrammaticToolCalling.TypeValue
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.AgentToolResourceProgrammaticToolCalling.TypeValue, enabled: Bool) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension OpenAI.AgentToolResourceProgrammaticToolCalling.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolResourceProgrammaticToolCalling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
