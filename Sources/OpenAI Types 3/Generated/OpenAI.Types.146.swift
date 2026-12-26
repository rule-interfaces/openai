public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseCustomToolCallInputDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseCustomToolCallInputDoneEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var itemId: String
        public var input: String
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, outputIndex: Int64, itemId: String, input: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.input = input
            self.agent = agent
            self.type = .responseCustomToolCallInputDone
        }

        private init(type: OpenAI.BetaResponseCustomToolCallInputDoneEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, itemId: String, input: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.input = input
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseCustomToolCallInputDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseCustomToolCallInputDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCustomToolCallInputDone = "response.custom_tool_call_input.done"
    }
}
