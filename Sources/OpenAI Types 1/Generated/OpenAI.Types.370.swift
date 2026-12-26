public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationCreatedByResourceAgent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationCreatedByResourceAgent.TypeValue
        public var sessionId: String
        public var toolCallId: String

        public init(sessionId: String, toolCallId: String) {
            self.sessionId = sessionId
            self.toolCallId = toolCallId
            self.type = .agent
        }

        private init(type: OpenAI.AutomationCreatedByResourceAgent.TypeValue, sessionId: String, toolCallId: String) {
            self.type = type
            self.sessionId = sessionId
            self.toolCallId = toolCallId
        }
    }
}

extension OpenAI.AutomationCreatedByResourceAgent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationCreatedByResourceAgent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent
    }
}
