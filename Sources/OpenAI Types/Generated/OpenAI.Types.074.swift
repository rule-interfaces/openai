public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseOutputItemAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseOutputItemAddedEvent.TypeValue
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var item: OpenAI.BetaOutputItem
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, sequenceNumber: Int64, item: OpenAI.BetaOutputItem, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
            self.agent = agent
            self.type = .responseOutputItemAdded
        }

        private init(type: OpenAI.BetaResponseOutputItemAddedEvent.TypeValue, outputIndex: Int64, sequenceNumber: Int64, item: OpenAI.BetaOutputItem, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseOutputItemAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseOutputItemAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputItemAdded = "response.output_item.added"
    }
}
