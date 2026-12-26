public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseReasoningTextDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseReasoningTextDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var text: String
        public var sequenceNumber: Int64

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, text: String, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
            self.type = .responseReasoningTextDone
        }

        private init(type: OpenAI.ResponseReasoningTextDoneEvent.TypeValue, itemId: String, outputIndex: Int64, contentIndex: Int64, text: String, sequenceNumber: Int64) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.text = text
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseReasoningTextDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseReasoningTextDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseReasoningTextDone = "response.reasoning_text.done"
    }
}
