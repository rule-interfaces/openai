public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionTurnContentPartDone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionTurnContentPartDone.TypeValue
        public var eventId: String
        public var sessionId: String
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var part: OpenAI.OutputTextResource
        public var turnId: String?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, itemId: String, outputIndex: Int64, contentIndex: Int64, part: OpenAI.OutputTextResource, turnId: String? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.part = part
            self.turnId = turnId
            self.obfuscation = obfuscation
            self.type = .agentSessionTurnContentPartDone
        }

        private init(
            type: OpenAI.SessionEventAgentSessionTurnContentPartDone.TypeValue,
            eventId: String,
            sessionId: String,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            part: OpenAI.OutputTextResource,
            turnId: String?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.part = part
            self.turnId = turnId
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionTurnContentPartDone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionTurnContentPartDone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurnContentPartDone = "agent.session.turn.content_part.done"
    }
}
