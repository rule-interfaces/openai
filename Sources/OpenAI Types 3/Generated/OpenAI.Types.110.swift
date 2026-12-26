public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseErrorEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseErrorEvent.TypeValue
        public var message: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?
        public var code: String?
        public var param: String?

        public init(message: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil, code: String? = nil, param: String? = nil) {
            self.message = message
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.code = code
            self.param = param
            self.type = .error
        }

        private init(type: OpenAI.BetaResponseErrorEvent.TypeValue, message: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?, code: String?, param: String?) {
            self.type = type
            self.message = message
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.code = code
            self.param = param
        }
    }
}

extension OpenAI.BetaResponseErrorEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseErrorEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
