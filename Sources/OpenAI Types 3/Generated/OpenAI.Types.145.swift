public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseCustomToolCallInputDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseCustomToolCallInputDeltaEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var itemId: String
        public var delta: String
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, outputIndex: Int64, itemId: String, delta: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.agent = agent
            self.type = .responseCustomToolCallInputDelta
        }

        private init(type: OpenAI.BetaResponseCustomToolCallInputDeltaEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, itemId: String, delta: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseCustomToolCallInputDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseCustomToolCallInputDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCustomToolCallInputDelta = "response.custom_tool_call_input.delta"
    }
}
