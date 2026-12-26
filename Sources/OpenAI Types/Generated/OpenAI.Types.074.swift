public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseIncompleteEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseIncompleteEvent.TypeValue
        public var response: OpenAI.BetaResponse
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(response: OpenAI.BetaResponse, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.response = response
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseIncomplete
        }

        private init(type: OpenAI.BetaResponseIncompleteEvent.TypeValue, response: OpenAI.BetaResponse, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.response = response
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseIncompleteEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseIncompleteEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseIncomplete = "response.incomplete"
    }
}
