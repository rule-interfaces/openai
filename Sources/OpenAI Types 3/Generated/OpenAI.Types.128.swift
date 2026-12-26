public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseTextDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseTextDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var delta: String
        public var sequenceNumber: Int64
        public var logprobs: [OpenAI.BetaResponseLogProb]
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, delta: String, sequenceNumber: Int64, logprobs: [OpenAI.BetaResponseLogProb], agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
            self.agent = agent
            self.type = .responseOutputTextDelta
        }

        private init(
            type: OpenAI.BetaResponseTextDeltaEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            delta: String,
            sequenceNumber: Int64,
            logprobs: [OpenAI.BetaResponseLogProb],
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.logprobs = logprobs
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseTextDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseTextDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputTextDelta = "response.output_text.delta"
    }
}
