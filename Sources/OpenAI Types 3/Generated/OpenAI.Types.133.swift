public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseImageGenCallCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseImageGenCallCompletedEvent.TypeValue
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var itemId: String
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, sequenceNumber: Int64, itemId: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.agent = agent
            self.type = .responseImageGenerationCallCompleted
        }

        private init(type: OpenAI.BetaResponseImageGenCallCompletedEvent.TypeValue, outputIndex: Int64, sequenceNumber: Int64, itemId: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.itemId = itemId
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseImageGenCallCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseImageGenCallCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseImageGenerationCallCompleted = "response.image_generation_call.completed"
    }
}
