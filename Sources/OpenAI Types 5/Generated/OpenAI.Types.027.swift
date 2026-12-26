public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreSearchResultsPage: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.VectorStoreSearchResultsPage.Object
        public var searchQuery: [String]
        public var data: [OpenAI.VectorStoreSearchResultItem]
        public var hasMore: Bool
        public var nextPage: String?

        public init(searchQuery: [String], data: [OpenAI.VectorStoreSearchResultItem], hasMore: Bool, nextPage: String? = nil) {
            self.searchQuery = searchQuery
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
            self.object = .vectorStoreSearchResultsPage
        }

        private init(object: OpenAI.VectorStoreSearchResultsPage.Object, searchQuery: [String], data: [OpenAI.VectorStoreSearchResultItem], hasMore: Bool, nextPage: String?) {
            self.object = object
            self.searchQuery = searchQuery
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
        }
    }
}

extension OpenAI.VectorStoreSearchResultsPage.Object {
    public var description: String { rawValue }
}

extension OpenAI.VectorStoreSearchResultsPage {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorStoreSearchResultsPage = "vector_store.search_results.page"
    }
}
