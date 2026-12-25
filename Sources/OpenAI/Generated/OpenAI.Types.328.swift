public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaRankingOptions: Hashable, Sendable, JSON.Coded {
        public var ranker: OpenAI.BetaRankingOptions.Ranker?
        public var scoreThreshold: Double?
        public var hybridSearch: OpenAI.BetaHybridSearchOptions?

        public init(ranker: OpenAI.BetaRankingOptions.Ranker? = nil, scoreThreshold: Double? = nil, hybridSearch: OpenAI.BetaHybridSearchOptions? = nil) {
            self.ranker = ranker
            self.scoreThreshold = scoreThreshold
            self.hybridSearch = hybridSearch
        }
    }
}

extension OpenAI.BetaRankingOptions {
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
    public enum BetaFilters: Hashable, Sendable, JSON.Coded {
        indirect case betaComparisonFilter(OpenAI.BetaComparisonFilter)
        indirect case betaCompoundFilter(OpenAI.BetaCompoundFilter)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["type", "key", "value"]) { return .betaComparisonFilter(try OpenAI.BetaComparisonFilter.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["type", "filters"]) { return .betaCompoundFilter(try OpenAI.BetaCompoundFilter.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaComparisonFilter(let value): try OpenAI.BetaComparisonFilter.coder.json(value)
                    case .betaCompoundFilter(let value): try OpenAI.BetaCompoundFilter.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWebSearchImageSettingsParam: Hashable, Sendable, JSON.Coded {
        public var maxResults: Int64?
        public var caption: Bool?

        public init(maxResults: Int64? = nil, caption: Bool? = nil) {
            self.maxResults = maxResults
            self.caption = caption
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPToolFilter: Hashable, Sendable, JSON.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}
