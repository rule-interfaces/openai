public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingOptions: Hashable, Sendable, JSON.Coded {
        public var ranker: OpenAI.RankingOptions.Ranker?
        public var scoreThreshold: Double?
        public var hybridSearch: OpenAI.HybridSearchOptions?

        public init(ranker: OpenAI.RankingOptions.Ranker? = nil, scoreThreshold: Double? = nil, hybridSearch: OpenAI.HybridSearchOptions? = nil) {
            self.ranker = ranker
            self.scoreThreshold = scoreThreshold
            self.hybridSearch = hybridSearch
        }
    }
}

extension OpenAI.RankingOptions {
    public enum Ranker: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case default2024MinusOne1minusOne5
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "default-2024-11-15": .default2024MinusOne1minusOne5
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .default2024MinusOne1minusOne5: "default-2024-11-15"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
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
    public struct WebSearchImageSettingsParam: Hashable, Sendable, JSON.Coded {
        public var maxResults: Int64?
        public var caption: Bool?

        public init(maxResults: Int64? = nil, caption: Bool? = nil) {
            self.maxResults = maxResults
            self.caption = caption
        }
    }
}
