public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseMCPListToolsFailedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseMCPListToolsFailedEvent.TypeValue
        public var itemId: String
        public var outputIndex: Int64
        public var sequenceNumber: Int64

        public init(itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
            self.type = .responseMcpListToolsFailed
        }

        private init(type: OpenAI.ResponseMCPListToolsFailedEvent.TypeValue, itemId: String, outputIndex: Int64, sequenceNumber: Int64) {
            self.type = type
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.sequenceNumber = sequenceNumber
        }
    }
}

extension OpenAI.ResponseMCPListToolsFailedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseMCPListToolsFailedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseMcpListToolsFailed = "response.mcp_list_tools.failed"
    }
}
