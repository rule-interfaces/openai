public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMCPCallArgumentsDoneEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseMCPCallArgumentsDoneEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var arguments: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, arguments: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.arguments = arguments
            self.sequenceNumber = sequenceNumber
            self.type = .responseMcpCallArgumentsDone
        }

        private init(type: OpenAI.ResponseMCPCallArgumentsDoneEvent.TypeValue, outputIndex: Int64, itemId: String, arguments: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.arguments = arguments
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseMCPCallArgumentsDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseMCPCallArgumentsDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpCallArgumentsDone = "response.mcp_call_arguments.done"
    }
}
