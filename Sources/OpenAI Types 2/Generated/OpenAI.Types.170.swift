public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseCustomToolCallInputDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseCustomToolCallInputDoneEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var itemId: String
        public var input: String

        public init(sequenceNumber: Int64, outputIndex: Int64, itemId: String, input: String) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.input = input
            self.type = .responseCustomToolCallInputDone
        }

        private init(type: OpenAI.ResponseCustomToolCallInputDoneEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, itemId: String, input: String) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.input = input
        }
    }
}

extension OpenAI.ResponseCustomToolCallInputDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseCustomToolCallInputDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCustomToolCallInputDone = "response.custom_tool_call_input.done"
    }
}
