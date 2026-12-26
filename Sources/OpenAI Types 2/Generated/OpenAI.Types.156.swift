public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseWebSearchCallSearchingEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseWebSearchCallSearchingEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.type = .responseWebSearchCallSearching
        }

        private init(type: OpenAI.ResponseWebSearchCallSearchingEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseWebSearchCallSearchingEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseWebSearchCallSearchingEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseWebSearchCallSearching = "response.web_search_call.searching"
    }
}
