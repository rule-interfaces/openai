public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseOutputItemAddedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseOutputItemAddedEvent.TypeValue
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var item: OpenAI.OutputItem

        public init(outputIndex: Int64, sequenceNumber: Int64, item: OpenAI.OutputItem) {
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
            self.type = .responseOutputItemAdded
        }

        private init(type: OpenAI.ResponseOutputItemAddedEvent.TypeValue, outputIndex: Int64, sequenceNumber: Int64, item: OpenAI.OutputItem) {
            self.type = type
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
        }
    }
}

extension OpenAI.ResponseOutputItemAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseOutputItemAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputItemAdded = "response.output_item.added"
    }
}
