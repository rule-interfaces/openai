public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionSubagentCreated: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionSubagentCreated.TypeValue
        public var eventId: String
        public var subagent: OpenAI.SubagentResource
        public var obfuscation: String?

        public init(eventId: String, subagent: OpenAI.SubagentResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.subagent = subagent
            self.obfuscation = obfuscation
            self.type = .agentSessionSubagentCreated
        }

        private init(type: OpenAI.SessionEventAgentSessionSubagentCreated.TypeValue, eventId: String, subagent: OpenAI.SubagentResource, obfuscation: String?) {
            self.type = type
            self.eventId = eventId
            self.subagent = subagent
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionSubagentCreated.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionSubagentCreated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionSubagentCreated = "agent.session.subagent.created"
    }
}
