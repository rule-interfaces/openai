public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamToolSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.PersistedAgentToolConfigParamToolSearch.TypeValue

        public init() {
            self.type = .toolSearch
        }

        private init(type: OpenAI.PersistedAgentToolConfigParamToolSearch.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.PersistedAgentToolConfigParamToolSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.PersistedAgentToolConfigParamToolSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearch = "tool_search"
    }
}
