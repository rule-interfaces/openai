public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseReasoningTextDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseReasoningTextDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var text: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, text: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseReasoningTextDone
        }

        private init(
            type: OpenAI.BetaResponseReasoningTextDoneEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            text: String,
            sequenceNumber: Int64,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseReasoningTextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseReasoningTextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningTextDone = "response.reasoning_text.done"
    }
}
