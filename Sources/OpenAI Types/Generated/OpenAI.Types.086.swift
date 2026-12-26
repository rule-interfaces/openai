public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseOutputItemDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseOutputItemDoneEvent.TypeValue
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var item: OpenAI.OutputItem

        public init(outputIndex: Int64, sequenceNumber: Int64, item: OpenAI.OutputItem) {
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
            self.type = .responseOutputItemDone
        }

        private init(type: OpenAI.ResponseOutputItemDoneEvent.TypeValue, outputIndex: Int64, sequenceNumber: Int64, item: OpenAI.OutputItem) {
            self.type = type
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.item = item
        }
    }
}

extension OpenAI.ResponseOutputItemDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseOutputItemDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseOutputItemDone = "response.output_item.done"
    }
}
