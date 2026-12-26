public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseCodeInterpreterCallCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseCodeInterpreterCallCompletedEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseCodeInterpreterCallCompleted
        }

        private init(type: OpenAI.BetaResponseCodeInterpreterCallCompletedEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseCodeInterpreterCallCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseCodeInterpreterCallCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallCompleted = "response.code_interpreter_call.completed"
    }
}
