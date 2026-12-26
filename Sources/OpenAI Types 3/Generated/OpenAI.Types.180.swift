public import JSON
public import JSON_Macros
public import OpenAI_Types_1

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

extension OpenAI.BetaRankingOptions.Ranker {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default-2024-11-15": .default2024MinusOne1minusOne5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .default2024MinusOne1minusOne5: "default-2024-11-15"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaRankingOptions {
    public enum Ranker: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case default2024MinusOne1minusOne5
        case other(String)
    }
}
