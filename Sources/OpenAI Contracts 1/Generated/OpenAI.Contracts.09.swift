public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAIContracts1.Organization.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: OpenAIContracts1.Organization.Groups.Users.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.UserListResource
            func create(groupId: String, _ request: OpenAIContracts1.Organization.Groups.Users.Request.Create) async throws(OpenAI.Failure) -> OpenAI.GroupUserAssignment
            func get(groupId: String, userId: String) async throws(OpenAI.Failure) -> OpenAI.GroupMemberUser
            func delete(groupId: String, userId: String) async throws(OpenAI.Failure) -> OpenAI.GroupUserDeletedResource
        }
    }
}

extension OpenAIContracts1.Organization.Groups.Users: HTTP.Interface {}

extension OpenAIContracts1.Organization.Groups.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/groups"
        \.groupId
        "users"
        HTTP.Query.form(OpenAIContracts1.Organization.Groups.Users.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Groups.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/groups"
        \.groupId
        "users"
        HTTP.Body.json(OpenAIContracts1.Organization.Groups.Users.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.Groups.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/groups"
        \.groupId
        "users"
        \.userId
    }
}

extension OpenAIContracts1.Organization.Groups.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/groups"
        \.groupId
        "users"
        \.userId
    }
}

extension OpenAIContracts1.Organization.Groups.Users {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Groups.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAIContracts1.Organization.Groups.Users.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts1.Organization.Groups.Users.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAIContracts1.Organization.Groups.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension OpenAIContracts1.Organization.Groups.Users.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Groups.Users.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
