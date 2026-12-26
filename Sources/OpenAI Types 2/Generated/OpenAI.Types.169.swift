public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseCustomToolCallInputDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseCustomToolCallInputDeltaEvent.TypeValue
        public var sequenceNumber: Int64
        public var outputIndex: Int64
        public var itemId: String
        public var delta: String

        public init(sequenceNumber: Int64, outputIndex: Int64, itemId: String, delta: String) {
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.type = .responseCustomToolCallInputDelta
        }

        private init(type: OpenAI.ResponseCustomToolCallInputDeltaEvent.TypeValue, sequenceNumber: Int64, outputIndex: Int64, itemId: String, delta: String) {
            self.type = type
            self.sequenceNumber = sequenceNumber
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
        }
    }
}

extension OpenAI.ResponseCustomToolCallInputDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseCustomToolCallInputDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCustomToolCallInputDelta = "response.custom_tool_call_input.delta"
    }
}
