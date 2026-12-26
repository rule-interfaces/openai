public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchActionSearch.TypeValue
        public var query: String?
        public var queries: [String]?
        public var sources: [OpenAI.WebSearchActionSearch.Sources]?

        public init(query: String? = nil, queries: [String]? = nil, sources: [OpenAI.WebSearchActionSearch.Sources]? = nil) {
            self.query = query
            self.queries = queries
            self.sources = sources
            self.type = .search
        }

        private init(type: OpenAI.WebSearchActionSearch.TypeValue, query: String?, queries: [String]?, sources: [OpenAI.WebSearchActionSearch.Sources]?) {
            self.type = type
            self.query = query
            self.queries = queries
            self.sources = sources
        }
    }
}

extension OpenAI.WebSearchActionSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchActionSearch.Sources.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.WebSearchActionSearch.Sources {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}

extension OpenAI.WebSearchActionSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case search
    }
}

extension OpenAI.WebSearchActionSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.WebSearchActionSearch.Sources.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
            self.type = .url
        }

        private init(type: OpenAI.WebSearchActionSearch.Sources.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.url = url
        }
    }
}
