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
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts3.Projects.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, groupId: String, _ query: OpenAIContracts3.Projects.Groups.Roles.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.RoleListResource
            func create(projectId: String, groupId: String, _ request: OpenAIContracts3.Projects.Groups.Roles.Request.Create) async throws(OpenAI.Failure) -> OpenAI.GroupRoleAssignment
            func get(projectId: String, groupId: String, roleId: String) async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails
            func delete(projectId: String, groupId: String, roleId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource
        }
    }
}

extension OpenAIContracts3.Projects.Groups.Roles: HTTP.Interface {}

extension OpenAIContracts3.Projects.Groups.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "groups"
        \.groupId
        "roles"
        HTTP.Query.form(OpenAIContracts3.Projects.Groups.Roles.Request.ListQuery.self)
    }
}

extension OpenAIContracts3.Projects.Groups.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "groups"
        \.groupId
        "roles"
        HTTP.Body.json(OpenAIContracts3.Projects.Groups.Roles.Request.Create.self)
    }
}

extension OpenAIContracts3.Projects.Groups.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "groups"
        \.groupId
        "roles"
        \.roleId
    }
}

extension OpenAIContracts3.Projects.Groups.Roles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "groups"
        \.groupId
        "roles"
        \.roleId
    }
}

extension OpenAIContracts3.Projects.Groups.Roles {
    public enum Request {}
}

extension OpenAIContracts3.Projects.Groups.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAIContracts3.Projects.Groups.Roles.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts3.Projects.Groups.Roles.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAIContracts3.Projects.Groups.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleId: String

        public init(roleId: String) {
            self.roleId = roleId
        }
    }
}

extension OpenAIContracts3.Projects.Groups.Roles.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Projects.Groups.Roles.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
