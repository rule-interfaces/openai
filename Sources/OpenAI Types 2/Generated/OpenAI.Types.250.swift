public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamHistory: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolConfigParamHistory.TypeValue
        public var storeId: String?

        public init(storeId: String? = nil) {
            self.storeId = storeId
            self.type = .history
        }

        private init(type: OpenAI.PersistedAgentToolConfigParamHistory.TypeValue, storeId: String?) {
            self.type = type
            self.storeId = storeId
        }
    }
}

extension OpenAI.PersistedAgentToolConfigParamHistory.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolConfigParamHistory {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case history
    }
}
