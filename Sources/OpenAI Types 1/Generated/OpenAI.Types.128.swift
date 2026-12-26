public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearchRankingOptions: Hashable, Sendable, JSON.Coded {
        public var scoreThreshold: Double
        public var ranker: OpenAI.FileSearchRankingOptions.Ranker?

        public init(scoreThreshold: Double, ranker: OpenAI.FileSearchRankingOptions.Ranker? = nil) {
            self.scoreThreshold = scoreThreshold
            self.ranker = ranker
        }
    }
}

extension OpenAI.FileSearchRankingOptions.Ranker {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default_2024_08_21": .default20240821
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .default20240821: "default_2024_08_21"
        case .other(let value): value
        }
    }
}

extension OpenAI.FileSearchRankingOptions {
    public enum Ranker: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case default20240821
        case other(String)
    }
}
