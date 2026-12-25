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
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyListResponse
            func get(projectId: String, apiKeyId: String, _ query: OpenAI.API.Organization.Projects.ApiKeys.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKey
            func update(projectId: String, apiKeyId: String, _ request: OpenAI.API.Organization.Projects.ApiKeys.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKey
            func delete(projectId: String, apiKeyId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyDeleteResponse
        }
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys: HTTP.Interface {}

extension OpenAI.API.Organization.Projects.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "api_keys"
        HTTP.Query.form(OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "api_keys"
        \.apiKeyId
        HTTP.Query.form(OpenAI.API.Organization.Projects.ApiKeys.Request.GetQuery.self)
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "api_keys"
        \.apiKeyId
        HTTP.Body.json(OpenAI.API.Organization.Projects.ApiKeys.Request.Update.self)
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "api_keys"
        \.apiKeyId
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys {
    public enum Request {}
}

extension OpenAI.API.Organization.Projects.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var ownerProjectAccess: OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery.OwnerProjectAccess?
        public var status: OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery.Status?

        public init(
            limit: Int64? = nil,
            after: String? = nil,
            ownerProjectAccess: OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery.OwnerProjectAccess? = nil,
            status: OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery.Status? = nil
        ) {
            self.limit = limit
            self.after = after
            self.ownerProjectAccess = ownerProjectAccess
            self.status = status
        }
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeDisabled: Bool?

        public init(includeDisabled: Bool? = nil) {
            self.includeDisabled = includeDisabled
        }
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var spendLimit: OpenAI.UpdateProjectKeySpendLimitParams?
        public var expiresInSeconds: Int64?
        public var scopes: [String]?

        public init(spendLimit: OpenAI.UpdateProjectKeySpendLimitParams? = nil, expiresInSeconds: Int64? = nil, scopes: [String]? = nil) {
            self.spendLimit = spendLimit
            self.expiresInSeconds = expiresInSeconds
            self.scopes = scopes
        }
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery {
    public enum OwnerProjectAccess: String, Hashable, Sendable, Form.Coded {
        case active
        case inactive
        case any
    }
}

extension OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded {
        case active
        case inactive
        case all
    }
}
