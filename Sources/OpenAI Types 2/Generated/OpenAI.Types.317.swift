public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolResourceToolSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolResourceToolSearch.TypeValue

        public init() {
            self.type = .toolSearch
        }

        private init(type: OpenAI.PersistedAgentToolResourceToolSearch.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.PersistedAgentToolResourceToolSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolResourceToolSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearch = "tool_search"
    }
}
