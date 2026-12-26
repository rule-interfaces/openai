public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseRefusalDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseRefusalDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var refusal: String
        public var sequenceNumber: Int64

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, refusal: String, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.refusal = refusal
            self.sequenceNumber = sequenceNumber
            self.type = .responseRefusalDone
        }

        private init(type: OpenAI.ResponseRefusalDoneEvent.TypeValue, itemId: String, outputIndex: Int64, contentIndex: Int64, refusal: String, sequenceNumber: Int64) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.refusal = refusal
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseRefusalDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseRefusalDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseRefusalDone = "response.refusal.done"
    }
}
