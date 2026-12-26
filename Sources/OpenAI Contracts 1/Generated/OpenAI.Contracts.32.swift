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

extension OpenAIContracts1.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAIContracts1.Organization.Roles.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.PublicRoleListResource
            func create(_ request: OpenAIContracts1.Organization.Roles.Request.Create) async throws(OpenAI.Failure) -> OpenAI.Role
            func get(roleId: String) async throws(OpenAI.Failure) -> OpenAI.Role
            func update(roleId: String, _ request: OpenAIContracts1.Organization.Roles.Request.Update) async throws(OpenAI.Failure) -> OpenAI.Role
            func delete(roleId: String) async throws(OpenAI.Failure) -> OpenAI.RoleDeletedResource
        }
    }
}

extension OpenAIContracts1.Organization.Roles: HTTP.Interface {}

extension OpenAIContracts1.Organization.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/roles"
        HTTP.Query.form(OpenAIContracts1.Organization.Roles.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/roles"
        HTTP.Body.json(OpenAIContracts1.Organization.Roles.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/roles"
        \.roleId
    }
}

extension OpenAIContracts1.Organization.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/roles"
        \.roleId
        HTTP.Body.json(OpenAIContracts1.Organization.Roles.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Roles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/roles"
        \.roleId
    }
}

extension OpenAIContracts1.Organization.Roles {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var order: OpenAIContracts1.Organization.Roles.Request.ListQuery.Order?

        public init(limit: Int64? = nil, after: String? = nil, order: OpenAIContracts1.Organization.Roles.Request.ListQuery.Order? = nil) {
            self.limit = limit
            self.after = after
            self.order = order
        }
    }
}

extension OpenAIContracts1.Organization.Roles.Request {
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

extension OpenAIContracts1.Organization.Roles.Request {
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

extension OpenAIContracts1.Organization.Roles.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Roles.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
