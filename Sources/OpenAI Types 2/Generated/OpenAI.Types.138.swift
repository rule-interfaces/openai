public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFileSearchCallCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseFileSearchCallCompletedEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.type = .responseFileSearchCallCompleted
        }

        private init(type: OpenAI.ResponseFileSearchCallCompletedEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseFileSearchCallCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseFileSearchCallCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFileSearchCallCompleted = "response.file_search_call.completed"
    }
}
