public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseContentPartAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseContentPartAddedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var part: OpenAI.BetaOutputContent
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, part: OpenAI.BetaOutputContent, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseContentPartAdded
        }

        private init(
            type: OpenAI.BetaResponseContentPartAddedEvent.TypeValue,
            itemId: String,
            outputIndex: Int64,
            contentIndex: Int64,
            part: OpenAI.BetaOutputContent,
            sequenceNumber: Int64,
            agent: OpenAI.BetaAgentTag?
        ) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseContentPartAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseContentPartAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseContentPartAdded = "response.content_part.added"
    }
}
