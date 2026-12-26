public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionTurnReasoningSummaryPartAdded: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartAdded.TypeValue
        public var eventId: String
        public var sessionId: String
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var part: OpenAI.SummaryTextResource
        public var turnId: String?
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, itemId: String, outputIndex: Int64, summaryIndex: Int64, part: OpenAI.SummaryTextResource, turnId: String? = nil, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.part = part
            self.turnId = turnId
            self.obfuscation = obfuscation
            self.type = .agentSessionTurnReasoningSummaryPartAdded
        }

        private init(
            type: OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartAdded.TypeValue,
            eventId: String,
            sessionId: String,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            part: OpenAI.SummaryTextResource,
            turnId: String?,
            obfuscation: String?
        ) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.part = part
            self.turnId = turnId
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartAdded.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartAdded {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurnReasoningSummaryPartAdded = "agent.session.turn.reasoning_summary_part.added"
    }
}
