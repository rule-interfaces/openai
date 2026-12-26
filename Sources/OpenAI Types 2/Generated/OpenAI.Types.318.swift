public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceProgrammaticToolCalling: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolResourceProgrammaticToolCalling.TypeValue
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.PersistedAgentToolResourceProgrammaticToolCalling.TypeValue, enabled: Bool) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension OpenAI.PersistedAgentToolResourceProgrammaticToolCalling.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolResourceProgrammaticToolCalling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
