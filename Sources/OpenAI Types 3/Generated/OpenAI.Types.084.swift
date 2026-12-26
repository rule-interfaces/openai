public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramItemParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.BetaProgramItemParam.TypeValue
        public var callId: String
        public var code: String
        public var fingerprint: String
        public var agent: OpenAI.BetaAgentTagParam?

        public init(id: String, callId: String, code: String, fingerprint: String, agent: OpenAI.BetaAgentTagParam? = nil) {
            self.id = id
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
            self.agent = agent
            self.type = .program
        }

        private init(id: String, type: OpenAI.BetaProgramItemParam.TypeValue, callId: String, code: String, fingerprint: String, agent: OpenAI.BetaAgentTagParam?) {
            self.id = id
            self.type = type
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
            self.agent = agent
        }
    }
}

extension OpenAI.BetaProgramItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaProgramItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case program
    }
}
