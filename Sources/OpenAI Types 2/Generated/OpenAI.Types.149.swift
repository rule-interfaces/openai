public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseReasoningSummaryTextDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseReasoningSummaryTextDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var text: String
        public var sequenceNumber: Int64

        public init(itemId: String, outputIndex: Int64, summaryIndex: Int64, text: String, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.type = .responseReasoningSummaryTextDone
        }

        private init(type: OpenAI.ResponseReasoningSummaryTextDoneEvent.TypeValue, itemId: String, outputIndex: Int64, summaryIndex: Int64, text: String, sequenceNumber: Int64) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseReasoningSummaryTextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseReasoningSummaryTextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryTextDone = "response.reasoning_summary_text.done"
    }
}
