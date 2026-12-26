public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseContentPartDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseContentPartDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var contentIndex: Int64
        public var sequenceNumber: Int64
        public var part: OpenAI.OutputContent

        public init(itemId: String, outputIndex: Int64, contentIndex: Int64, sequenceNumber: Int64, part: OpenAI.OutputContent) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
            self.type = .responseContentPartDone
        }

        private init(type: OpenAI.ResponseContentPartDoneEvent.TypeValue, itemId: String, outputIndex: Int64, contentIndex: Int64, sequenceNumber: Int64, part: OpenAI.OutputContent) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.contentIndex = contentIndex
            self.sequenceNumber = sequenceNumber
            self.part = part
        }
    }
}

extension OpenAI.ResponseContentPartDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseContentPartDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseContentPartDone = "response.content_part.done"
    }
}
