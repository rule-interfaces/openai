public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseReasoningSummaryPartDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseReasoningSummaryPartDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var sequenceNumber: Int64
        public var part: OpenAI.ResponseReasoningSummaryPartDoneEvent.Part
        public var status: String?

        public init(itemId: String, outputIndex: Int64, summaryIndex: Int64, sequenceNumber: Int64, part: OpenAI.ResponseReasoningSummaryPartDoneEvent.Part, status: String? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.status = status
            self.type = .responseReasoningSummaryPartDone
        }

        private init(
            type: OpenAI.ResponseReasoningSummaryPartDoneEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            sequenceNumber: Int64,
            part: OpenAI.ResponseReasoningSummaryPartDoneEvent.Part,
            status: String?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.status = status
        }
    }
}

extension OpenAI.ResponseReasoningSummaryPartDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseReasoningSummaryPartDoneEvent.Part.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseReasoningSummaryPartDoneEvent.Part {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summaryText = "summary_text"
    }
}

extension OpenAI.ResponseReasoningSummaryPartDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryPartDone = "response.reasoning_summary_part.done"
    }
}

extension OpenAI.ResponseReasoningSummaryPartDoneEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Part: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseReasoningSummaryPartDoneEvent.Part.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .summaryText
        }

        private init(type: OpenAI.ResponseReasoningSummaryPartDoneEvent.Part.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}
