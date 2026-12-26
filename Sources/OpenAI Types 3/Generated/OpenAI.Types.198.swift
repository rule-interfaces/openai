public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClockCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaClockCall.TypeValue
        public var id: String
        public var callId: String
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, callId: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.callId = callId
            self.agent = agent
            self.type = .clockCall
        }

        private init(type: OpenAI.BetaClockCall.TypeValue, id: String, callId: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.callId = callId
            self.agent = agent
        }
    }
}

extension OpenAI.BetaClockCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaClockCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clockCall = "clock_call"
    }
}
