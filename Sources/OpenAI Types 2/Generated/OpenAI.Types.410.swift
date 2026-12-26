public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionResourceSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchActionResourceSearch.TypeValue
        public var query: String?
        public var queries: [String]?

        public init(query: String? = nil, queries: [String]? = nil) {
            self.query = query
            self.queries = queries
            self.type = .search
        }

        private init(type: OpenAI.WebSearchActionResourceSearch.TypeValue, query: String?, queries: [String]?) {
            self.type = type
            self.query = query
            self.queries = queries
        }
    }
}

extension OpenAI.WebSearchActionResourceSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchActionResourceSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case search
    }
}
