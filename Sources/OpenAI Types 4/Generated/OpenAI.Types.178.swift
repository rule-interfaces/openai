public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunStepDetailsToolCallsFileSearchObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.RunStepDetailsToolCallsFileSearchObject.TypeValue
        public var fileSearch: OpenAI.RunStepDetailsToolCallsFileSearchObject.FileSearch

        public init(id: String, fileSearch: OpenAI.RunStepDetailsToolCallsFileSearchObject.FileSearch) {
            self.id = id
            self.fileSearch = fileSearch
            self.type = .fileSearch
        }

        private init(id: String, type: OpenAI.RunStepDetailsToolCallsFileSearchObject.TypeValue, fileSearch: OpenAI.RunStepDetailsToolCallsFileSearchObject.FileSearch) {
            self.id = id
            self.type = type
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAI.RunStepDetailsToolCallsFileSearchObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunStepDetailsToolCallsFileSearchObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}

extension OpenAI.RunStepDetailsToolCallsFileSearchObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var rankingOptions: OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject?
        public var results: [OpenAI.RunStepDetailsToolCallsFileSearchResultObject]?

        public init(rankingOptions: OpenAI.RunStepDetailsToolCallsFileSearchRankingOptionsObject? = nil, results: [OpenAI.RunStepDetailsToolCallsFileSearchResultObject]? = nil) {
            self.rankingOptions = rankingOptions
            self.results = results
        }
    }
}
