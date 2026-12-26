public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UserListResource.Object
        public var data: [OpenAI.GroupUser]
        public var hasMore: Bool
        public var next: String?

        public init(data: [OpenAI.GroupUser], hasMore: Bool, next: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.next = next
            self.object = .list
        }

        private init(object: OpenAI.UserListResource.Object, data: [OpenAI.GroupUser], hasMore: Bool, next: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI.UserListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.UserListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
