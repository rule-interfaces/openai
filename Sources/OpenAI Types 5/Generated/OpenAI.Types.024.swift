public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListVectorStoreFilesResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.VectorStoreFileObject]
        public var firstId: String
        public var lastId: String
        public var hasMore: Bool

        public init(object: String, data: [OpenAI.VectorStoreFileObject], firstId: String, lastId: String, hasMore: Bool) {
            self.object = object
            self.data = data
            self.firstId = firstId
            self.lastId = lastId
            self.hasMore = hasMore
        }
    }
}
