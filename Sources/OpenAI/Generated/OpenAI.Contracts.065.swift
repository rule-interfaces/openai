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

extension OpenAI.API.Organization.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, _ query: OpenAI.API.Organization.Projects.Users.Request.GetProjectIdQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectUserListResponse
            func create(projectId: String, _ request: OpenAI.API.Organization.Projects.Users.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ProjectUser
            func get(projectId: String, userId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectUser
            func update(projectId: String, userId: String, _ request: OpenAI.API.Organization.Projects.Users.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectUser
            func delete(projectId: String, userId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectUserDeleteResponse
        }
    }
}

extension OpenAI.API.Organization.Projects.Users: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.Users.GetProjectIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "users"
        HTTP.Query.form(OpenAI.API.Organization.Projects.Users.Request.GetProjectIdQueryQuery.self)
    }
}

extension OpenAI.API.Organization.Projects.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "users"
        HTTP.Body.json(OpenAI.API.Organization.Projects.Users.Request.Create.self)
    }
}

extension OpenAI.API.Organization.Projects.Users.GetProjectIdUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "users"
        \.userId
    }
}

extension OpenAI.API.Organization.Projects.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "users"
        \.userId
        HTTP.Body.json(OpenAI.API.Organization.Projects.Users.Request.Update.self)
    }
}

extension OpenAI.API.Organization.Projects.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "users"
        \.userId
    }
}

extension OpenAI.API.Organization.Projects.Users {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetProjectIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}

extension OpenAI.API.Organization.Projects.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var userId: String?
        public var email: String?

        public init(role: String, userId: String? = nil, email: String? = nil) {
            self.role = role
            self.userId = userId
            self.email = email
        }
    }
}

extension OpenAI.API.Organization.Projects.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: String?

        public init(role: String? = nil) {
            self.role = role
        }
    }
}
