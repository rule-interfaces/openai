public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseReasoningSummaryPartAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseReasoningSummaryPartAddedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var sequenceNumber: Int64
        public var part: OpenAI.BetaResponseReasoningSummaryPartAddedEvent.Part
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, summaryIndex: Int64, sequenceNumber: Int64, part: OpenAI.BetaResponseReasoningSummaryPartAddedEvent.Part, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.agent = agent
            self.type = .responseReasoningSummaryPartAdded
        }

        private init(
            type: OpenAI.BetaResponseReasoningSummaryPartAddedEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            sequenceNumber: Int64,
            part: OpenAI.BetaResponseReasoningSummaryPartAddedEvent.Part,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseReasoningSummaryPartAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseReasoningSummaryPartAddedEvent.Part.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseReasoningSummaryPartAddedEvent.Part {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summaryText = "summary_text"
    }
}

extension OpenAI.BetaResponseReasoningSummaryPartAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryPartAdded = "response.reasoning_summary_part.added"
    }
}

extension OpenAI.BetaResponseReasoningSummaryPartAddedEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Part: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseReasoningSummaryPartAddedEvent.Part.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .summaryText
        }

        private init(type: OpenAI.BetaResponseReasoningSummaryPartAddedEvent.Part.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}
