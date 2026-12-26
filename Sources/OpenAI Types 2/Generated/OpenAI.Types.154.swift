public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseWebSearchCallCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseWebSearchCallCompletedEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.type = .responseWebSearchCallCompleted
        }

        private init(type: OpenAI.ResponseWebSearchCallCompletedEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseWebSearchCallCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseWebSearchCallCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseWebSearchCallCompleted = "response.web_search_call.completed"
    }
}
