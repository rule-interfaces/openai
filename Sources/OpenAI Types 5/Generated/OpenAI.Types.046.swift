public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaFileSearchTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaFileSearchTool.TypeValue
        public var vectorStoreIds: [String]
        public var maxNumResults: Int64?
        public var rankingOptions: OpenAI.BetaRankingOptions?
        public var filters: OpenAI.BetaFilters?

        public init(vectorStoreIds: [String], maxNumResults: Int64? = nil, rankingOptions: OpenAI.BetaRankingOptions? = nil, filters: OpenAI.BetaFilters? = nil) {
            self.vectorStoreIds = vectorStoreIds
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.filters = filters
            self.type = .fileSearch
        }

        private init(type: OpenAI.BetaFileSearchTool.TypeValue, vectorStoreIds: [String], maxNumResults: Int64?, rankingOptions: OpenAI.BetaRankingOptions?, filters: OpenAI.BetaFilters?) {
            self.type = type
            self.vectorStoreIds = vectorStoreIds
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.filters = filters
        }
    }
}

extension OpenAI.BetaFileSearchTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaFileSearchTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
