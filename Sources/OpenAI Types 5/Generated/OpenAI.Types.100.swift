public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionSubagentActive: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionSubagentActive.TypeValue
        public var eventId: String
        public var subagent: OpenAI.SubagentResource
        public var obfuscation: String?

        public init(eventId: String, subagent: OpenAI.SubagentResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.subagent = subagent
            self.obfuscation = obfuscation
            self.type = .agentSessionSubagentActive
        }

        private init(type: OpenAI.SessionEventAgentSessionSubagentActive.TypeValue, eventId: String, subagent: OpenAI.SubagentResource, obfuscation: String?) {
            self.type = type
            self.eventId = eventId
            self.subagent = subagent
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionSubagentActive.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionSubagentActive {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionSubagentActive = "agent.session.subagent.active"
    }
}
