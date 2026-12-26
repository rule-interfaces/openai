public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFunctionCallArgumentsDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseFunctionCallArgumentsDeltaEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var delta: String
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, delta: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.delta = delta
            self.agent = agent
            self.type = .responseFunctionCallArgumentsDelta
        }

        private init(type: OpenAI.BetaResponseFunctionCallArgumentsDeltaEvent.TypeValue, itemId: String, outputIndex: Int64, sequenceNumber: Int64, delta: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.delta = delta
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseFunctionCallArgumentsDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseFunctionCallArgumentsDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFunctionCallArgumentsDelta = "response.function_call_arguments.delta"
    }
}
