public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDeleteResponse: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.UserDeleteResponse.Object
        public var id: String
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationUserDeleted
        }

        private init(object: OpenAI.UserDeleteResponse.Object, id: String, deleted: Bool) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension OpenAI.UserDeleteResponse.Object {
    public var description: String { rawValue }
}

extension OpenAI.UserDeleteResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUserDeleted = "organization.user.deleted"
    }
}
