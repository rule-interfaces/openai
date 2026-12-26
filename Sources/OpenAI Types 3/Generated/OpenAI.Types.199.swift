public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClockCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaClockCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var output: String
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, callId: String, output: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.callId = callId
            self.output = output
            self.agent = agent
            self.type = .clockCallOutput
        }

        private init(type: OpenAI.BetaClockCallOutput.TypeValue, id: String, callId: String, output: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
            self.agent = agent
        }
    }
}

extension OpenAI.BetaClockCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaClockCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clockCallOutput = "clock_call_output"
    }
}
