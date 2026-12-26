public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamProgrammaticToolCalling: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolConfigParamProgrammaticToolCalling.TypeValue
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
            self.type = .programmaticToolCalling
        }

        private init(type: OpenAI.AgentToolConfigParamProgrammaticToolCalling.TypeValue, enabled: Bool?) {
            self.type = type
            self.enabled = enabled
        }
    }
}

extension OpenAI.AgentToolConfigParamProgrammaticToolCalling.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolConfigParamProgrammaticToolCalling {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programmaticToolCalling = "programmatic_tool_calling"
    }
}
