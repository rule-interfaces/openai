public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseReasoningSummaryTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseReasoningSummaryTextDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var delta: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, summaryIndex: Int64, delta: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseReasoningSummaryTextDelta
        }

        private init(
            type: OpenAI.BetaResponseReasoningSummaryTextDeltaEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            delta: String,
            sequenceNumber: Int64,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseReasoningSummaryTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseReasoningSummaryTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryTextDelta = "response.reasoning_summary_text.delta"
    }
}
