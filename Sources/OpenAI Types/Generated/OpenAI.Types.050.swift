public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.SessionListResource.Object
        public var data: [OpenAI.SessionResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenAI.SessionResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(object: OpenAI.SessionListResource.Object, data: [OpenAI.SessionResource], hasMore: Bool, firstId: String?, lastId: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI.SessionListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SessionListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
