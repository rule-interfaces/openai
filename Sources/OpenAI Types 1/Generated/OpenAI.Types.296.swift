public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToolConfigParamToolSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AgentToolConfigParamToolSearch.TypeValue

        public init() {
            self.type = .toolSearch
        }

        private init(type: OpenAI.AgentToolConfigParamToolSearch.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.AgentToolConfigParamToolSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AgentToolConfigParamToolSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearch = "tool_search"
    }
}
