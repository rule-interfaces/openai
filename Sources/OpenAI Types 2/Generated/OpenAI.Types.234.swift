public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionTurnOutputTextDelta: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionTurnOutputTextDelta.TypeValue
        public var eventId: String
        public var sessionId: String
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var delta: String
        public var turnId: String?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, itemId: String, outputIndex: Int64, contentIndex: Int64, delta: String, turnId: String? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.turnId = turnId
            self.obfuscation = obfuscation
            self.type = .agentSessionTurnOutputTextDelta
        }

        private init(
            type: OpenAI.SessionEventAgentSessionTurnOutputTextDelta.TypeValue,
            eventId: String,
            sessionId: String,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            delta: String,
            turnId: String?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.turnId = turnId
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionTurnOutputTextDelta.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionTurnOutputTextDelta {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurnOutputTextDelta = "agent.session.turn.output_text.delta"
    }
}
