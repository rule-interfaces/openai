public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFunctionCallArgumentsDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseFunctionCallArgumentsDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var arguments: String
        public var agent: OpenAI.BetaAgentTag?

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, arguments: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.arguments = arguments
            self.agent = agent
            self.type = .responseFunctionCallArgumentsDone
        }

        private init(type: OpenAI.BetaResponseFunctionCallArgumentsDoneEvent.TypeValue, itemId: String, outputIndex: Int64, sequenceNumber: Int64, arguments: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.arguments = arguments
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseFunctionCallArgumentsDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseFunctionCallArgumentsDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFunctionCallArgumentsDone = "response.function_call_arguments.done"
    }
}
