public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseCodeInterpreterCallCodeDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseCodeInterpreterCallCodeDoneEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var code: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, itemId: String, code: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.code = code
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseCodeInterpreterCallCodeDone
        }

        private init(type: OpenAI.BetaResponseCodeInterpreterCallCodeDoneEvent.TypeValue, outputIndex: Int64, itemId: String, code: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.code = code
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseCodeInterpreterCallCodeDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseCodeInterpreterCallCodeDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallCodeDone = "response.code_interpreter_call_code.done"
    }
}
