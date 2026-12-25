public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompoundFilter: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.CompoundFilter.TypeValue
        public var filters: [OpenAI.CompoundFilter.Filters]

        public init(type: OpenAI.CompoundFilter.TypeValue, filters: [OpenAI.CompoundFilter.Filters]) {
            self.type = type
            self.filters = filters
        }
    }
}

extension OpenAI.CompoundFilter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case and
        case or
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "and": .and
                case "or": .or
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .and: "and"
            case .or: "or"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.CompoundFilter {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case comparisonFilter(OpenAI.ComparisonFilter)
        indirect case compoundFilter(OpenAI.CompoundFilter)
        case other(JSON)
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
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreSearchResultsPage: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var searchQuery: [String]
        public var data: [OpenAI.VectorStoreSearchResultItem]
        public var hasMore: Bool
        public var nextPage: String?

        public init(object: String, searchQuery: [String], data: [OpenAI.VectorStoreSearchResultItem], hasMore: Bool, nextPage: String? = nil) {
            self.object = object
            self.searchQuery = searchQuery
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SafetyCaseResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var entityIdentifier: String
        public var notice: OpenAI.SafetyCaseNotice
        public var reason: String?

        public init(id: String, object: String, createdAt: Int64, entityIdentifier: String, notice: OpenAI.SafetyCaseNotice, reason: String? = nil) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.entityIdentifier = entityIdentifier
            self.notice = notice
            self.reason = reason
        }
    }
}
