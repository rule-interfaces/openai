public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFailedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseFailedEvent.TypeValue
        public var sequenceNumber: Int64
        public var response: OpenAI.BetaResponse
        public var agent: OpenAI.BetaAgentTag?

        public init(sequenceNumber: Int64, response: OpenAI.BetaResponse, agent: OpenAI.BetaAgentTag? = nil) {
            self.sequenceNumber = sequenceNumber
            self.response = response
            self.agent = agent
            self.type = .responseFailed
        }

        private init(type: OpenAI.BetaResponseFailedEvent.TypeValue, sequenceNumber: Int64, response: OpenAI.BetaResponse, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.response = response
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseFailedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseFailedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFailed = "response.failed"
    }
}
