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

extension OpenAI.API.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAI.API.Projects.Roles.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.PublicRoleListResource
            func create(projectId: String, _ request: OpenAI.API.Projects.Roles.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Role
            func get(projectId: String, roleId: String) async throws(OpenAI.Failure) -> OpenAI.Role
            func update(projectId: String, roleId: String, _ request: OpenAI.API.Projects.Roles.Request.Update) async throws(OpenAI.Failure) -> OpenAI.Role
            func delete(projectId: String, roleId: String) async throws(OpenAI.Failure) -> OpenAI.RoleDeletedResource
        }
    }
}

extension OpenAI.API.Projects.Roles: HTTP.Interface {}

extension OpenAI.API.Projects.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "roles"
        HTTP.Query.form(OpenAI.API.Projects.Roles.Request.ListQuery.self)
    }
}

extension OpenAI.API.Projects.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "roles"
        HTTP.Body.json(OpenAI.API.Projects.Roles.Request.Create.self)
    }
}

extension OpenAI.API.Projects.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "roles"
        \.roleId
    }
}

extension OpenAI.API.Projects.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "roles"
        \.roleId
        HTTP.Body.json(OpenAI.API.Projects.Roles.Request.Update.self)
    }
}

extension OpenAI.API.Projects.Roles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "roles"
        \.roleId
    }
}

extension OpenAI.API.Projects.Roles {
    public enum Request {}
}

extension OpenAI.API.Projects.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAI.API.Projects.Roles.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Projects.Roles.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAI.API.Projects.Roles.Request {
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

extension OpenAI.API.Projects.Roles.Request {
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

extension OpenAI.API.Projects.Roles.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
