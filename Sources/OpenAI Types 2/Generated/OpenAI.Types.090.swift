public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreFileContentResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.VectorStoreFileContentResponse.Object
        public var data: [OpenAI.VectorStoreFileContentResponse.Data]
        public var hasMore: Bool
        public var nextPage: String?

        public init(data: [OpenAI.VectorStoreFileContentResponse.Data], hasMore: Bool, nextPage: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
            self.object = .vectorStoreFileContentPage
        }

        private init(object: OpenAI.VectorStoreFileContentResponse.Object, data: [OpenAI.VectorStoreFileContentResponse.Data], hasMore: Bool, nextPage: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.nextPage = nextPage
        }
    }
}

extension OpenAI.VectorStoreFileContentResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.VectorStoreFileContentResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vectorStoreFileContentPage = "vector_store.file_content.page"
    }
}

extension OpenAI.VectorStoreFileContentResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var text: String?

        public init(type: String? = nil, text: String? = nil) {
            self.type = type
            self.text = text
        }
    }
}
