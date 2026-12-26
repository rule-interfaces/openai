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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var roles: OpenAIContracts1.Organization.Users.Roles { get }
            func list(_ query: OpenAIContracts1.Organization.Users.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.UserListResponse
            func get(userId: String) async throws(OpenAI.Failure) -> OpenAI.User
            func update(userId: String, _ request: OpenAIContracts1.Organization.Users.Request.Update) async throws(OpenAI.Failure) -> OpenAI.User
            func delete(userId: String) async throws(OpenAI.Failure) -> OpenAI.UserDeleteResponse
        }
    }
}

extension OpenAIContracts1.Organization.Users: HTTP.Interface {}

extension OpenAIContracts1.Organization.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/users"
        HTTP.Query.form(OpenAIContracts1.Organization.Users.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/users"
        \.userId
    }
}

extension OpenAIContracts1.Organization.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/users"
        \.userId
        HTTP.Body.json(OpenAIContracts1.Organization.Users.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/users"
        \.userId
    }
}

extension OpenAIContracts1.Organization.Users {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var emails: [String]?

        public init(limit: Int64? = nil, after: String? = nil, emails: [String]? = nil) {
            self.limit = limit
            self.after = after
            self.emails = emails
        }
    }
}

extension OpenAIContracts1.Organization.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var roleId: String?
        public var technicalLevel: String?
        public var developerPersona: String?

        public init(role: String? = nil, roleId: String? = nil, technicalLevel: String? = nil, developerPersona: String? = nil) {
            self.role = role
            self.roleId = roleId
            self.technicalLevel = technicalLevel
            self.developerPersona = developerPersona
        }
    }
}
