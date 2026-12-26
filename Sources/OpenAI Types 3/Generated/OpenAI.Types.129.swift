public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseTextDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseTextDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var text: String
        public var sequenceNumber: Int64
        public var logprobs: [OpenAI.BetaResponseLogProb]
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, text: String, sequenceNumber: Int64, logprobs: [OpenAI.BetaResponseLogProb], agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
            self.agent = agent
            self.type = .responseOutputTextDone
        }

        private init(
            type: OpenAI.BetaResponseTextDoneEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            text: String,
            sequenceNumber: Int64,
            logprobs: [OpenAI.BetaResponseLogProb],
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseTextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseTextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextDone = "response.output_text.done"
    }
}
