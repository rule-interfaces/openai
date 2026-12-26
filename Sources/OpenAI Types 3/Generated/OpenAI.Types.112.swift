public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFileSearchCallInProgressEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseFileSearchCallInProgressEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseFileSearchCallInProgress
        }

        private init(type: OpenAI.BetaResponseFileSearchCallInProgressEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseFileSearchCallInProgressEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseFileSearchCallInProgressEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFileSearchCallInProgress = "response.file_search_call.in_progress"
    }
}
