public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseRefusalDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseRefusalDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var refusal: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, refusal: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.refusal = refusal
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseRefusalDone
        }

        private init(
            type: OpenAI.BetaResponseRefusalDoneEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            refusal: String,
            sequenceNumber: Int64,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.refusal = refusal
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseRefusalDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseRefusalDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseRefusalDone = "response.refusal.done"
    }
}
