public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionRequiresAction: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionRequiresAction.TypeValue
        public var eventId: String
        public var session: OpenAI.SessionResource
        public var obfuscation: String?

        public init(eventId: String, session: OpenAI.SessionResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.session = session
            self.obfuscation = obfuscation
            self.type = .agentSessionRequiresAction
        }

        private init(type: OpenAI.SessionEventAgentSessionRequiresAction.TypeValue, eventId: String, session: OpenAI.SessionResource, obfuscation: String?) {
            self.type = type
            self.eventId = eventId
            self.session = session
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionRequiresAction.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionRequiresAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionRequiresAction = "agent.session.requires_action"
    }
}
