public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseCodeInterpreterCallInterpretingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseCodeInterpreterCallInterpretingEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseCodeInterpreterCallInterpreting
        }

        private init(type: OpenAI.BetaResponseCodeInterpreterCallInterpretingEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseCodeInterpreterCallInterpretingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseCodeInterpreterCallInterpretingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallInterpreting = "response.code_interpreter_call.interpreting"
    }
}
