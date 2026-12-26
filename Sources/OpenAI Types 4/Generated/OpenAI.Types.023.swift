public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleListResource: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.RoleListResource.Object
        public var data: [OpenAI.AssignedRoleDetails]
        public var hasMore: Bool
        public var next: String?

        public init(data: [OpenAI.AssignedRoleDetails], hasMore: Bool, next: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.next = next
            self.object = .list
        }

        private init(object: OpenAI.RoleListResource.Object, data: [OpenAI.AssignedRoleDetails], hasMore: Bool, next: String?) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI.RoleListResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.RoleListResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
