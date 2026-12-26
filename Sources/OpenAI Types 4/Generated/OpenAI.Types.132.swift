public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventAgentSessionTurnReasoningSummaryPartDone: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartDone.TypeValue
        public var eventId: String
        public var sessionId: String
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var part: OpenAI.SummaryTextResource
        public var turnId: String?
        public var status: String?
        public var obfuscation: String?

        public init(
            eventId: String,
            sessionId: String,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            part: OpenAI.SummaryTextResource,
            turnId: String? = nil,
            status: String? = nil,
            obfuscation: String? = nil
        ) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.part = part
            self.turnId = turnId
            self.status = status
            self.obfuscation = obfuscation
            self.type = .agentSessionTurnReasoningSummaryPartDone
        }

        private init(
            type: OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartDone.TypeValue,
            eventId: String,
            sessionId: String,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            part: OpenAI.SummaryTextResource,
            turnId: String?,
            status: String?,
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
            self.status = status
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartDone.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartDone {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTurnReasoningSummaryPartDone = "agent.session.turn.reasoning_summary_part.done"
    }
}
