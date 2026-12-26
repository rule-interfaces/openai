public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseIncompleteEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseIncompleteEvent.TypeValue
        public var response: OpenAI.Response
        public var sequenceNumber: Int64

        public init(response: OpenAI.Response, sequenceNumber: Int64) {
            self.response = response
            self.sequenceNumber = sequenceNumber
            self.type = .responseIncomplete
        }

        private init(type: OpenAI.ResponseIncompleteEvent.TypeValue, response: OpenAI.Response, sequenceNumber: Int64) {
            self.type = type
            self.response = response
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseIncompleteEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseIncompleteEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseIncomplete = "response.incomplete"
    }
}
