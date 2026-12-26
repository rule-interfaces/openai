public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchActionSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaWebSearchActionSearch.TypeValue
        public var query: String?
        public var queries: [String]?
        public var sources: [OpenAI.BetaWebSearchActionSearch.Sources]?

        public init(query: String? = nil, queries: [String]? = nil, sources: [OpenAI.BetaWebSearchActionSearch.Sources]? = nil) {
            self.query = query
            self.queries = queries
            self.sources = sources
            self.type = .search
        }

        private init(type: OpenAI.BetaWebSearchActionSearch.TypeValue, query: String?, queries: [String]?, sources: [OpenAI.BetaWebSearchActionSearch.Sources]?) {
            self.type = type
            self.query = query
            self.queries = queries
            self.sources = sources
        }
    }
}

extension OpenAI.BetaWebSearchActionSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaWebSearchActionSearch.Sources.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaWebSearchActionSearch.Sources {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}

extension OpenAI.BetaWebSearchActionSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case search
    }
}

extension OpenAI.BetaWebSearchActionSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaWebSearchActionSearch.Sources.TypeValue
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.url = url
            self.type = .url
        }

        private init(type: OpenAI.BetaWebSearchActionSearch.Sources.TypeValue, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) {
            self.type = type
            self.url = url
        }
    }
}
