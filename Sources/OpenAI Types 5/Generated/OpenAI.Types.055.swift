public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseContentPartDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseContentPartDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var sequenceNumber: Int64
        public var part: OpenAI.BetaOutputContent
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, sequenceNumber: Int64, part: OpenAI.BetaOutputContent, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.agent = agent
            self.type = .responseContentPartDone
        }

        private init(
            type: OpenAI.BetaResponseContentPartDoneEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            sequenceNumber: Int64,
            part: OpenAI.BetaOutputContent,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseContentPartDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseContentPartDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseContentPartDone = "response.content_part.done"
    }
}
