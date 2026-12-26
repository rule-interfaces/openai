public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgram: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaProgram.TypeValue
        public var id: String
        public var callId: String
        public var code: String
        public var fingerprint: String
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, callId: String, code: String, fingerprint: String, agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
            self.agent = agent
            self.type = .program
        }

        private init(type: OpenAI.BetaProgram.TypeValue, id: String, callId: String, code: String, fingerprint: String, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
            self.agent = agent
        }
    }
}

extension OpenAI.BetaProgram.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaProgram {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case program
    }
}
