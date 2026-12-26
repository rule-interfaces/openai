public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMCPCallArgumentsDeltaEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseMCPCallArgumentsDeltaEvent.TypeValue
        public var outputIndex: Int64
        public var itemId: String
        public var delta: String
        public var sequenceNumber: Int64

        public init(outputIndex: Int64, itemId: String, delta: String, sequenceNumber: Int64) {
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.sequenceNumber = sequenceNumber
            self.type = .responseMcpCallArgumentsDelta
        }

        private init(type: OpenAI.ResponseMCPCallArgumentsDeltaEvent.TypeValue, outputIndex: Int64, itemId: String, delta: String, sequenceNumber: Int64) {
            self.type = type
            self.outputIndex = outputIndex
            self.itemId = itemId
            self.delta = delta
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseMCPCallArgumentsDeltaEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseMCPCallArgumentsDeltaEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpCallArgumentsDelta = "response.mcp_call_arguments.delta"
    }
}
