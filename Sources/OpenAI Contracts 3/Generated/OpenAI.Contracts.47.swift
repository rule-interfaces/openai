public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VectorStores: VectorStores.Interface, Sendable {
        public protocol Interface {
            var fileBatches: OpenAIContracts3.VectorStores.FileBatches { get }
            var files: OpenAIContracts3.VectorStores.Files { get }
            func get(_ query: OpenAIContracts3.VectorStores.Request.GetQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ListVectorStoresResponse
            func create(_ request: OpenAIContracts3.VectorStores.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject
            func get(vectorStoreId: String) async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject
            func update(vectorStoreId: String, _ request: OpenAIContracts3.VectorStores.Request.Update) async throws(OpenAI.Failure) -> OpenAI.VectorStoreObject
            func delete(vectorStoreId: String) async throws(OpenAI.Failure) -> OpenAI.DeleteVectorStoreResponse
            func search(vectorStoreId: String, _ request: OpenAIContracts3.VectorStores.Request.Search) async throws(OpenAI.Failure) -> OpenAI.VectorStoreSearchResultsPage
        }
    }
}

extension OpenAIContracts3.VectorStores: HTTP.Interface {}

extension OpenAIContracts3.VectorStores.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector_stores"
        HTTP.Query.form(OpenAIContracts3.VectorStores.Request.GetQueryQuery.self)
    }
}

extension OpenAIContracts3.VectorStores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector_stores"
        HTTP.Body.json(OpenAIContracts3.VectorStores.Request.Create.self)
    }
}

extension OpenAIContracts3.VectorStores.GetVectorStoreId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vector_stores"
        \.vectorStoreId
    }
}

extension OpenAIContracts3.VectorStores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector_stores"
        \.vectorStoreId
        HTTP.Body.json(OpenAIContracts3.VectorStores.Request.Update.self)
    }
}

extension OpenAIContracts3.VectorStores.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vector_stores"
        \.vectorStoreId
    }
}

extension OpenAIContracts3.VectorStores.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vector_stores"
        \.vectorStoreId
        "search"
        HTTP.Body.json(OpenAIContracts3.VectorStores.Request.Search.self)
    }
}

extension OpenAIContracts3.VectorStores {
    public enum Request {}
}

extension OpenAIContracts3.VectorStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts3.VectorStores.Request.GetQueryQuery.Order?
        public var after: String?
        public var before: String?

        public init(limit: Int64? = nil, order: OpenAIContracts3.VectorStores.Request.GetQueryQuery.Order? = nil, after: String? = nil, before: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.before = before
        }
    }
}

extension OpenAIContracts3.VectorStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fileIds: [String]?
        public var name: String?
        public var description: String?
        public var expiresAfter: OpenAI.VectorStoreExpirationAfter?
        public var chunkingStrategy: OpenAIContracts3.VectorStores.Request.Create.ChunkingStrategy?
        public var metadata: [String: String]?

        public init(
            fileIds: [String]? = nil,
            name: String? = nil,
            description: String? = nil,
            expiresAfter: OpenAI.VectorStoreExpirationAfter? = nil,
            chunkingStrategy: OpenAIContracts3.VectorStores.Request.Create.ChunkingStrategy? = nil,
            metadata: [String: String]? = nil
        ) {
            self.fileIds = fileIds
            self.name = name
            self.description = description
            self.expiresAfter = expiresAfter
            self.chunkingStrategy = chunkingStrategy
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.VectorStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var expiresAfter: OpenAIContracts3.VectorStores.Request.Update.ExpiresAfter?
        public var metadata: [String: String]?

        public init(name: String? = nil, expiresAfter: OpenAIContracts3.VectorStores.Request.Update.ExpiresAfter? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.expiresAfter = expiresAfter
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.VectorStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var query: OpenAIContracts3.VectorStores.Request.Search.Query
        public var rewriteQuery: Bool?
        public var maxNumResults: Int64?
        public var filters: OpenAIContracts3.VectorStores.Request.Search.Filters?
        public var rankingOptions: OpenAIContracts3.VectorStores.Request.Search.RankingOptions?

        public init(
            query: OpenAIContracts3.VectorStores.Request.Search.Query,
            rewriteQuery: Bool? = nil,
            maxNumResults: Int64? = nil,
            filters: OpenAIContracts3.VectorStores.Request.Search.Filters? = nil,
            rankingOptions: OpenAIContracts3.VectorStores.Request.Search.RankingOptions? = nil
        ) {
            self.query = query
            self.rewriteQuery = rewriteQuery
            self.maxNumResults = maxNumResults
            self.filters = filters
            self.rankingOptions = rankingOptions
        }
    }
}

extension OpenAIContracts3.VectorStores.Request.GetQueryQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.VectorStores.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts3.VectorStores.Request.Create.ChunkingStrategy {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") { return .staticChunkingStrategyRequestParam(try OpenAI.StaticChunkingStrategyRequestParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("auto") { return .autoChunkingStrategyRequestParam(try OpenAI.AutoChunkingStrategyRequestParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .autoChunkingStrategyRequestParam(let value): try OpenAI.AutoChunkingStrategyRequestParam.coder.json(value)
                case .staticChunkingStrategyRequestParam(let value): try OpenAI.StaticChunkingStrategyRequestParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.VectorStores.Request.Create {
    public enum ChunkingStrategy: Hashable, Sendable, JSON.Coded {
        indirect case autoChunkingStrategyRequestParam(OpenAI.AutoChunkingStrategyRequestParam)
        indirect case staticChunkingStrategyRequestParam(OpenAI.StaticChunkingStrategyRequestParam)
        case other(JSON)
    }
}

extension OpenAIContracts3.VectorStores.Request.Update.ExpiresAfter.Anchor {
    public var description: String { rawValue }
}

extension OpenAIContracts3.VectorStores.Request.Update.ExpiresAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case lastActiveAt = "last_active_at"
    }
}

extension OpenAIContracts3.VectorStores.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfter: Hashable, Sendable, JSON.Coded {
        public let anchor: OpenAIContracts3.VectorStores.Request.Update.ExpiresAfter.Anchor
        public var days: Int64

        public init(days: Int64) {
            self.days = days
            self.anchor = .lastActiveAt
        }

        private init(anchor: OpenAIContracts3.VectorStores.Request.Update.ExpiresAfter.Anchor, days: Int64) {
            self.anchor = anchor
            self.days = days
        }
    }
}

extension OpenAIContracts3.VectorStores.Request.Search.Query {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.VectorStores.Request.Search.Filters {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["type", "key", "value"]) { return .comparisonFilter(try OpenAI.ComparisonFilter.coder.parse(json: json)) }
                if json.isObject && OpenAI.has(json, ["type", "filters"]) { return .compoundFilter(try OpenAI.CompoundFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .comparisonFilter(let value): try OpenAI.ComparisonFilter.coder.json(value)
                case .compoundFilter(let value): try OpenAI.CompoundFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.VectorStores.Request.Search.RankingOptions.Ranker {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "default-2024-11-15": .default2024MinusOne1minusOne5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .default2024MinusOne1minusOne5: "default-2024-11-15"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.VectorStores.Request.Search.RankingOptions {
    public enum Ranker: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case default2024MinusOne1minusOne5
        case other(String)
    }
}

extension OpenAIContracts3.VectorStores.Request.Search {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}

extension OpenAIContracts3.VectorStores.Request.Search {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case comparisonFilter(OpenAI.ComparisonFilter)
        indirect case compoundFilter(OpenAI.CompoundFilter)
        case other(JSON)
    }
}

extension OpenAIContracts3.VectorStores.Request.Search {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingOptions: Hashable, Sendable, JSON.Coded {
        public var ranker: OpenAIContracts3.VectorStores.Request.Search.RankingOptions.Ranker?
        public var scoreThreshold: Double?

        public init(ranker: OpenAIContracts3.VectorStores.Request.Search.RankingOptions.Ranker? = nil, scoreThreshold: Double? = nil) {
            self.ranker = ranker
            self.scoreThreshold = scoreThreshold
        }
    }
}
