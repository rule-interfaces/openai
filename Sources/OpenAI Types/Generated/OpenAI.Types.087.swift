public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseQueuedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseQueuedEvent.TypeValue
        public var response: OpenAI.Response
        public var sequenceNumber: Int64

        public init(response: OpenAI.Response, sequenceNumber: Int64) {
            self.response = response
            self.sequenceNumber = sequenceNumber
            self.type = .responseQueued
        }

        private init(type: OpenAI.ResponseQueuedEvent.TypeValue, response: OpenAI.Response, sequenceNumber: Int64) {
            self.type = type
            self.response = response
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseQueuedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseQueuedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseQueued = "response.queued"
    }
}
