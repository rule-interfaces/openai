public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearchTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.FileSearchTool.TypeValue
        public var vectorStoreIds: [String]
        public var maxNumResults: Int64?
        public var rankingOptions: OpenAI.RankingOptions?
        public var filters: OpenAI.Filters?

        public init(vectorStoreIds: [String], maxNumResults: Int64? = nil, rankingOptions: OpenAI.RankingOptions? = nil, filters: OpenAI.Filters? = nil) {
            self.vectorStoreIds = vectorStoreIds
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.filters = filters
            self.type = .fileSearch
        }

        private init(type: OpenAI.FileSearchTool.TypeValue, vectorStoreIds: [String], maxNumResults: Int64?, rankingOptions: OpenAI.RankingOptions?, filters: OpenAI.Filters?) {
            self.type = type
            self.vectorStoreIds = vectorStoreIds
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.filters = filters
        }
    }
}

extension OpenAI.FileSearchTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FileSearchTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
