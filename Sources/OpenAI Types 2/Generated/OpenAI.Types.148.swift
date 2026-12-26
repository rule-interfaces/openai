public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseReasoningSummaryTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseReasoningSummaryTextDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var delta: String
        public var sequenceNumber: Int64

        public init(itemId: String, outputIndex: Int64, summaryIndex: Int64, delta: String, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.type = .responseReasoningSummaryTextDelta
        }

        private init(type: OpenAI.ResponseReasoningSummaryTextDeltaEvent.TypeValue, itemId: String, outputIndex: Int64, summaryIndex: Int64, delta: String, sequenceNumber: Int64) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseReasoningSummaryTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseReasoningSummaryTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryTextDelta = "response.reasoning_summary_text.delta"
    }
}
