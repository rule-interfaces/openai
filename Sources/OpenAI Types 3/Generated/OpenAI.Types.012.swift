public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantToolsFileSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AssistantToolsFileSearch.TypeValue
        public var fileSearch: OpenAI.AssistantToolsFileSearch.FileSearch?

        public init(fileSearch: OpenAI.AssistantToolsFileSearch.FileSearch? = nil) {
            self.fileSearch = fileSearch
            self.type = .fileSearch
        }

        private init(type: OpenAI.AssistantToolsFileSearch.TypeValue, fileSearch: OpenAI.AssistantToolsFileSearch.FileSearch?) {
            self.type = type
            self.fileSearch = fileSearch
        }
    }
}

extension OpenAI.AssistantToolsFileSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AssistantToolsFileSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}

extension OpenAI.AssistantToolsFileSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearch: Hashable, Sendable, JSON.Coded {
        public var maxNumResults: Int64?
        public var rankingOptions: OpenAI.FileSearchRankingOptions?

        public init(maxNumResults: Int64? = nil, rankingOptions: OpenAI.FileSearchRankingOptions? = nil) {
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
        }
    }
}
