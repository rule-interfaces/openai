public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseReasoningSummaryPartDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseReasoningSummaryPartDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var summaryIndex: Int64
        public var sequenceNumber: Int64
        public var part: OpenAI.BetaResponseReasoningSummaryPartDoneEvent.Part
        public var agent: OpenAI.BetaAgentTag?
        public var status: String?

        public init(
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            sequenceNumber: Int64,
            part: OpenAI.BetaResponseReasoningSummaryPartDoneEvent.Part,
            agent: OpenAI.BetaAgentTag? = nil,
            status: String? = nil
        ) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.agent = agent
            self.status = status
            self.type = .responseReasoningSummaryPartDone
        }

        private init(
            type: OpenAI.BetaResponseReasoningSummaryPartDoneEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            summaryIndex: Int64,
            sequenceNumber: Int64,
            part: OpenAI.BetaResponseReasoningSummaryPartDoneEvent.Part,
            agent: OpenAI.BetaAgentTag?,
            status: String?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.summaryIndex = summaryIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.agent = agent
            self.status = status
        }
    }
}

extension OpenAI.BetaResponseReasoningSummaryPartDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseReasoningSummaryPartDoneEvent.Part.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseReasoningSummaryPartDoneEvent.Part {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summaryText = "summary_text"
    }
}

extension OpenAI.BetaResponseReasoningSummaryPartDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningSummaryPartDone = "response.reasoning_summary_part.done"
    }
}

extension OpenAI.BetaResponseReasoningSummaryPartDoneEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Part: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseReasoningSummaryPartDoneEvent.Part.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .summaryText
        }

        private init(type: OpenAI.BetaResponseReasoningSummaryPartDoneEvent.Part.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}
