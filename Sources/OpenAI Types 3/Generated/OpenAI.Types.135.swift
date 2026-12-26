public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseImageGenCallInProgressEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseImageGenCallInProgressEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseImageGenerationCallInProgress
        }

        private init(type: OpenAI.BetaResponseImageGenCallInProgressEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseImageGenCallInProgressEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseImageGenCallInProgressEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseImageGenerationCallInProgress = "response.image_generation_call.in_progress"
    }
}
