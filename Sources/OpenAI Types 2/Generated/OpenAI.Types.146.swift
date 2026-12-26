public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseReasoningSummaryPartAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseReasoningSummaryPartAddedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var sequenceNumber: Int64
        public var part: OpenAI.ResponseReasoningSummaryPartAddedEvent.Part

        public init(itemId: String, outputIndex: Int64, summaryIndex: Int64, sequenceNumber: Int64, part: OpenAI.ResponseReasoningSummaryPartAddedEvent.Part) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.type = .responseReasoningSummaryPartAdded
        }

        private init(
            type: OpenAI.ResponseReasoningSummaryPartAddedEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            sequenceNumber: Int64,
            part: OpenAI.ResponseReasoningSummaryPartAddedEvent.Part
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
        }
    }
}

extension OpenAI.ResponseReasoningSummaryPartAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseReasoningSummaryPartAddedEvent.Part.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseReasoningSummaryPartAddedEvent.Part {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summaryText = "summary_text"
    }
}

extension OpenAI.ResponseReasoningSummaryPartAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryPartAdded = "response.reasoning_summary_part.added"
    }
}

extension OpenAI.ResponseReasoningSummaryPartAddedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Part: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseReasoningSummaryPartAddedEvent.Part.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .summaryText
        }

        private init(type: OpenAI.ResponseReasoningSummaryPartAddedEvent.Part.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}
