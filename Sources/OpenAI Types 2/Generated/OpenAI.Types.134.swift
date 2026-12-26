public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseCodeInterpreterCallInProgressEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseCodeInterpreterCallInProgressEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
            self.type = .responseCodeInterpreterCallInProgress
        }

        private init(type: OpenAI.ResponseCodeInterpreterCallInProgressEvent.TypeValue, outputIndex: Int64, itemId: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseCodeInterpreterCallInProgressEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseCodeInterpreterCallInProgressEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseCodeInterpreterCallInProgress = "response.code_interpreter_call.in_progress"
    }
}
