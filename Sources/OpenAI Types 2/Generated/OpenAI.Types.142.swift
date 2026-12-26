public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFunctionCallArgumentsDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseFunctionCallArgumentsDoneEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64
        public var arguments: String

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64, arguments: String) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.arguments = arguments
            self.type = .responseFunctionCallArgumentsDone
        }

        private init(type: OpenAI.ResponseFunctionCallArgumentsDoneEvent.TypeValue, itemId: String, outputIndex: Int64, sequenceNumber: Int64, arguments: String) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.arguments = arguments
        }
    }
}

extension OpenAI.ResponseFunctionCallArgumentsDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseFunctionCallArgumentsDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseFunctionCallArgumentsDone = "response.function_call_arguments.done"
    }
}
