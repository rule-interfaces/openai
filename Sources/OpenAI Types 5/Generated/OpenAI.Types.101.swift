public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionSubagentClosed: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionSubagentClosed.TypeValue
        public var eventId: String
        public var subagent: OpenAI.SubagentResource
        public var obfuscation: String?

        public init(eventId: String, subagent: OpenAI.SubagentResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.subagent = subagent
            self.obfuscation = obfuscation
            self.type = .agentSessionSubagentClosed
        }

        private init(type: OpenAI.SessionEventAgentSessionSubagentClosed.TypeValue, eventId: String, subagent: OpenAI.SubagentResource, obfuscation: String?) {
            self.type = type
            self.eventId = eventId
            self.subagent = subagent
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionSubagentClosed.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionSubagentClosed {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionSubagentClosed = "agent.session.subagent.closed"
    }
}
