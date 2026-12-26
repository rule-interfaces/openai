public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, _ query: OpenAIContracts1.Organization.Projects.Users.Request.GetProjectIdQueryQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectUserListResponse
            func create(
                projectId: String,
                _ request: OpenAIContracts1.Organization.Projects.Users.Request.Create
            ) async throws(OpenAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OpenAI.ProjectUser>
            func get(projectId: String, userId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectUser
            func update(projectId: String, userId: String, _ request: OpenAIContracts1.Organization.Projects.Users.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectUser
            func delete(projectId: String, userId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectUserDeleteResponse
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Users: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.Users.GetProjectIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "users"
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.Users.Request.GetProjectIdQueryQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "users"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.Users.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<OpenAI.ProjectUser.Codec>>, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(OpenAI.ProjectUser.coder)), or: OpenAI.Failure.refusal)
    }
}

extension OpenAIContracts1.Organization.Projects.Users.GetProjectIdUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "users"
        \.userId
    }
}

extension OpenAIContracts1.Organization.Projects.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "users"
        \.userId
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.Users.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "users"
        \.userId
    }
}

extension OpenAIContracts1.Organization.Projects.Users {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.Users.Request {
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

extension OpenAIContracts1.Organization.Projects.Users.Request {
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

extension OpenAIContracts1.Organization.Projects.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: String?

        public init(role: String? = nil) {
            self.role = role
        }
    }
}
