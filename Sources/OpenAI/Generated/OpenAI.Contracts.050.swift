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
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: OpenAI.API.Organization.Groups.Roles.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.RoleListResource
            func create(groupId: String, _ request: OpenAI.API.Organization.Groups.Roles.Request.Create) async throws(OpenAI.Failure) -> OpenAI.GroupRoleAssignment
            func get(groupId: String, roleId: String) async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails
            func delete(groupId: String, roleId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource
        }
    }
}

extension OpenAI.API.Organization.Groups.Roles: HTTP.Interface {}

extension OpenAI.API.Organization.Groups.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/groups"
        \.groupId
        "roles"
        HTTP.Query.form(OpenAI.API.Organization.Groups.Roles.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Groups.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/groups"
        \.groupId
        "roles"
        HTTP.Body.json(OpenAI.API.Organization.Groups.Roles.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Groups.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/groups"
        \.groupId
        "roles"
        \.roleId
    }
}

extension OpenAI.API.Organization.Groups.Roles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/groups"
        \.groupId
        "roles"
        \.roleId
    }
}

extension OpenAI.API.Organization.Groups.Roles {
    public enum Request {}
}

extension OpenAI.API.Organization.Groups.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAI.API.Organization.Groups.Roles.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Organization.Groups.Roles.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAI.API.Organization.Groups.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleId: String

        public init(roleId: String) {
            self.roleId = roleId
        }
    }
}

extension OpenAI.API.Organization.Groups.Roles.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
