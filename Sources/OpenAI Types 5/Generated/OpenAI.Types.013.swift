public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectApiKeyListResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectApiKeyListResponse.Object
        public var data: [OpenAI.ProjectApiKey]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.ProjectApiKey], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(object: OpenAI.ProjectApiKeyListResponse.Object, data: [OpenAI.ProjectApiKey], hasMore: Bool, firstId: String?, lastId: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.ProjectApiKeyListResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectApiKeyListResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
