public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFailedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseFailedEvent.TypeValue
        public var sequenceNumber: Int64
        public var response: OpenAI.Response

        public init(sequenceNumber: Int64, response: OpenAI.Response) {
            self.sequenceNumber = sequenceNumber
            self.response = response
            self.type = .responseFailed
        }

        private init(type: OpenAI.ResponseFailedEvent.TypeValue, sequenceNumber: Int64, response: OpenAI.Response) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.response = response
        }
    }
}

extension OpenAI.ResponseFailedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseFailedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFailed = "response.failed"
    }
}
