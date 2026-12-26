public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamProgrammaticToolCalling: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolConfigParamProgrammaticToolCalling.TypeValue
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.PersistedAgentToolConfigParamProgrammaticToolCalling.TypeValue, enabled: Bool?) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension OpenAI.PersistedAgentToolConfigParamProgrammaticToolCalling.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolConfigParamProgrammaticToolCalling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
