public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerCallSafetyCheckParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var code: String?
        public var message: String?

        public init(id: String, code: String? = nil, message: String? = nil) {
            self.id = id
            self.code = code
            self.message = message
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerScreenshotImage: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var imageUrl: String?
        public var fileId: String?

        public init(type: String, imageUrl: String? = nil, fileId: String? = nil) {
            self.type = type
            self.imageUrl = imageUrl
            self.fileId = fileId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchActionSearch: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var query: String?
        public var queries: [String]?
        public var sources: [OpenAI.WebSearchActionSearch.Sources]?

        public init(type: String, query: String? = nil, queries: [String]? = nil, sources: [OpenAI.WebSearchActionSearch.Sources]? = nil) {
            self.type = type
            self.query = query
            self.queries = queries
            self.sources = sources
        }
    }
}

extension OpenAI.WebSearchActionSearch {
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
    public struct WebSearchActionOpenPage: Hashable, Sendable, JSON.Coded {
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
    public struct WebSearchActionFind: Hashable, Sendable, JSON.Coded {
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
