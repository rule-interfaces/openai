public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchActionSearch: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var query: String?
        public var queries: [String]?
        public var sources: [OpenAI.BetaWebSearchActionSearch.Sources]?

        public init(type: String, query: String? = nil, queries: [String]? = nil, sources: [OpenAI.BetaWebSearchActionSearch.Sources]? = nil) {
            self.type = type
            self.query = query
            self.queries = queries
            self.sources = sources
        }
    }
}

extension OpenAI.BetaWebSearchActionSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String

        public init(type: String, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchActionOpenPage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String?

        public init(type: String, url: String? = nil) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchActionFind: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var pattern: String
        public var url: String?

        public init(type: String, pattern: String, url: String? = nil) {
            self.type = type
            self.pattern = pattern
            self.url = url
        }
    }
}

extension OpenAI {
    public enum BetaWebSearchResult: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.BetaWebSearchResult.Object)
        indirect case betaWebSearchImageResult(OpenAI.BetaWebSearchImageResult)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("image_result") { return .betaWebSearchImageResult(try OpenAI.BetaWebSearchImageResult.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text_result") { return .object(try OpenAI.BetaWebSearchResult.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.BetaWebSearchResult.Object.coder.json(value)
                    case .betaWebSearchImageResult(let value): try OpenAI.BetaWebSearchImageResult.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.BetaWebSearchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var url: String?
        public var title: String?
        public var snippet: String?

        public init(type: String, url: String? = nil, title: String? = nil, snippet: String? = nil) {
            self.type = type
            self.url = url
            self.title = title
            self.snippet = snippet
        }
    }
}
