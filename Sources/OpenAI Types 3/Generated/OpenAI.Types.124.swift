public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseReasoningTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseReasoningTextDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var delta: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, delta: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseReasoningTextDelta
        }

        private init(
            type: OpenAI.BetaResponseReasoningTextDeltaEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            delta: String,
            sequenceNumber: Int64,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseReasoningTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseReasoningTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningTextDelta = "response.reasoning_text.delta"
    }
}
