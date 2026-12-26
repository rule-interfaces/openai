public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFileSearchCallSearchingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseFileSearchCallSearchingEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64
        public var agent: OpenAI.BetaAgentTag?

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag? = nil) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
            self.type = .responseFileSearchCallSearching
        }

        private init(type: OpenAI.BetaResponseFileSearchCallSearchingEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.agent = agent
        }
    }
}

extension OpenAI.BetaResponseFileSearchCallSearchingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseFileSearchCallSearchingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFileSearchCallSearching = "response.file_search_call.searching"
    }
}
