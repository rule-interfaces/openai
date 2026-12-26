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
public import OpenAI_Types_5

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyListResponse
            func get(projectId: String, apiKeyId: String, _ query: OpenAIContracts1.Organization.Projects.ApiKeys.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKey
            func update(projectId: String, apiKeyId: String, _ request: OpenAIContracts1.Organization.Projects.ApiKeys.Request.Update) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKey
            func delete(projectId: String, apiKeyId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyDeleteResponse
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "api_keys"
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "api_keys"
        \.apiKeyId
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.ApiKeys.Request.GetQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "api_keys"
        \.apiKeyId
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.ApiKeys.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "api_keys"
        \.apiKeyId
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?
        public var ownerProjectAccess: OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.OwnerProjectAccess?
        public var status: OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.Status?

        public init(
            limit: Int64? = nil,
            after: String? = nil,
            ownerProjectAccess: OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.OwnerProjectAccess? = nil,
            status: OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.Status? = nil
        ) {
            self.limit = limit
            self.after = after
            self.ownerProjectAccess = ownerProjectAccess
            self.status = status
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeDisabled: Bool?

        public init(includeDisabled: Bool? = nil) {
            self.includeDisabled = includeDisabled
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Request {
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

extension OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.OwnerProjectAccess {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery {
    public enum OwnerProjectAccess: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case any
    }
}

extension OpenAIContracts1.Organization.Projects.ApiKeys.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case all
    }
}
