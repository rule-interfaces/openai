public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseOutputItemDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseOutputItemDoneEvent.TypeValue
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var item: OpenAI.BetaOutputItem
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, sequenceNumber: Int64, item: OpenAI.BetaOutputItem, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
            self.agent = agent
            self.type = .responseOutputItemDone
        }

        private init(type: OpenAI.BetaResponseOutputItemDoneEvent.TypeValue, outputIndex: Int64, sequenceNumber: Int64, item: OpenAI.BetaOutputItem, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseOutputItemDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseOutputItemDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputItemDone = "response.output_item.done"
    }
}
