public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolResourceHistory: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolResourceHistory.TypeValue
        public var storeId: String?

        public init(storeId: String? = nil) {
            self.storeId = storeId
            self.type = .history
        }

        private init(type: OpenAI.AgentToolResourceHistory.TypeValue, storeId: String?) {
            self.type = type
            self.storeId = storeId
        }
    }
}

extension OpenAI.AgentToolResourceHistory.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolResourceHistory {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case history
    }
}
