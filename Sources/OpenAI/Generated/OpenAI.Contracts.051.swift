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

extension OpenAI.API.Organization.Groups {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: OpenAI.API.Organization.Groups.Users.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.UserListResource
            func create(groupId: String, _ request: OpenAI.API.Organization.Groups.Users.Request.Create) async throws(OpenAI.Failure) -> OpenAI.GroupUserAssignment
            func get(groupId: String, userId: String) async throws(OpenAI.Failure) -> OpenAI.GroupMemberUser
            func delete(groupId: String, userId: String) async throws(OpenAI.Failure) -> OpenAI.GroupUserDeletedResource
        }
    }
}

extension OpenAI.API.Organization.Groups.Users: HTTP.Interface {}

extension OpenAI.API.Organization.Groups.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/groups"
        \.groupId
        "users"
        HTTP.Query.form(OpenAI.API.Organization.Groups.Users.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Groups.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/groups"
        \.groupId
        "users"
        HTTP.Body.json(OpenAI.API.Organization.Groups.Users.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Groups.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/groups"
        \.groupId
        "users"
        \.userId
    }
}

extension OpenAI.API.Organization.Groups.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/groups"
        \.groupId
        "users"
        \.userId
    }
}

extension OpenAI.API.Organization.Groups.Users {
    public enum Request {}
}

extension OpenAI.API.Organization.Groups.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAI.API.Organization.Groups.Users.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Organization.Groups.Users.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAI.API.Organization.Groups.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}

extension OpenAI.API.Organization.Groups.Users.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
