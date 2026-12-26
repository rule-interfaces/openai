public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicRoleListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.PublicRoleListResource.Object
        public var data: [OpenAI.Role]
        public var hasMore: Bool
        public var next: String?

        public init(data: [OpenAI.Role], hasMore: Bool, next: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.next = next
            self.object = .list
        }

        private init(object: OpenAI.PublicRoleListResource.Object, data: [OpenAI.Role], hasMore: Bool, next: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI.PublicRoleListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.PublicRoleListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
