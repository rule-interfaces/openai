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
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts3.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAIContracts3.Projects.Roles.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.PublicRoleListResource
            func create(projectId: String, _ request: OpenAIContracts3.Projects.Roles.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Role
            func get(projectId: String, roleId: String) async throws(OpenAI.Failure) -> OpenAI.Role
            func update(projectId: String, roleId: String, _ request: OpenAIContracts3.Projects.Roles.Request.Update) async throws(OpenAI.Failure) -> OpenAI.Role
            func delete(projectId: String, roleId: String) async throws(OpenAI.Failure) -> OpenAI.RoleDeletedResource
        }
    }
}

extension OpenAIContracts3.Projects.Roles: HTTP.Interface {}

extension OpenAIContracts3.Projects.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "roles"
        HTTP.Query.form(OpenAIContracts3.Projects.Roles.Request.ListQuery.self)
    }
}

extension OpenAIContracts3.Projects.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "roles"
        HTTP.Body.json(OpenAIContracts3.Projects.Roles.Request.Create.self)
    }
}

extension OpenAIContracts3.Projects.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "roles"
        \.roleId
    }
}

extension OpenAIContracts3.Projects.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "roles"
        \.roleId
        HTTP.Body.json(OpenAIContracts3.Projects.Roles.Request.Update.self)
    }
}

extension OpenAIContracts3.Projects.Roles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "roles"
        \.roleId
    }
}

extension OpenAIContracts3.Projects.Roles {
    public enum Request {}
}

extension OpenAIContracts3.Projects.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAIContracts3.Projects.Roles.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts3.Projects.Roles.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAIContracts3.Projects.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleName: String
        public var permissions: [String]
        public var description: String?

        public init(roleName: String, permissions: [String], description: String? = nil) {
            self.roleName = roleName
            self.permissions = permissions
            self.description = description
        }
    }
}

extension OpenAIContracts3.Projects.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?
        public var description: String?
        public var roleName: String?

        public init(permissions: [String]? = nil, description: String? = nil, roleName: String? = nil) {
            self.permissions = permissions
            self.description = description
            self.roleName = roleName
        }
    }
}

extension OpenAIContracts3.Projects.Roles.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Projects.Roles.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
