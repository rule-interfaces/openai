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
public import OpenAI_Types_5

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccounts: ServiceAccounts.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccountListResponse
            func create(
                projectId: String,
                _ request: OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Create
            ) async throws(OpenAI.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OpenAI.ProjectServiceAccountCreateResponse>
            func get(projectId: String, serviceAccountId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccount
            func update(
                projectId: String,
                serviceAccountId: String,
                _ request: OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Update
            ) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccount
            func delete(projectId: String, serviceAccountId: String) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccountDeleteResponse
            func apiKeys(
                projectId: String,
                serviceAccountId: String,
                _ request: OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.ApiKeys
            ) async throws(OpenAI.Failure) -> OpenAI.ServiceAccountApiKeyBody
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts: HTTP.Interface {}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "service_accounts"
        HTTP.Query.form(OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "service_accounts"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<OpenAI.ProjectServiceAccountCreateResponse.Codec>>, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(OpenAI.ProjectServiceAccountCreateResponse.coder)), or: OpenAI.Failure.refusal)
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/projects"
        \.projectId
        "service_accounts"
        \.serviceAccountId
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "service_accounts"
        \.serviceAccountId
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Update.self)
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/projects"
        \.projectId
        "service_accounts"
        \.serviceAccountId
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.ApiKeys: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/projects"
        \.projectId
        "service_accounts"
        \.serviceAccountId
        "api_keys"
        HTTP.Body.json(OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.ApiKeys.self)
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts {
    public enum Request {}
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var spendLimit: OpenAI.CreateSpendLimitParams?
        public var createServiceAccountOnly: Bool?
        public var expiresInSeconds: Int64?

        public init(name: String, spendLimit: OpenAI.CreateSpendLimitParams? = nil, createServiceAccountOnly: Bool? = nil, expiresInSeconds: Int64? = nil) {
            self.name = name
            self.spendLimit = spendLimit
            self.createServiceAccountOnly = createServiceAccountOnly
            self.expiresInSeconds = expiresInSeconds
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var role: OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Update.Role?

        public init(name: String? = nil, role: OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Update.Role? = nil) {
            self.name = name
            self.role = role
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeys: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var scopes: [String]?
        public var expiresInSeconds: Int64?
        public var spendLimit: OpenAI.CreateSpendLimitParams?

        public init(name: String? = nil, scopes: [String]? = nil, expiresInSeconds: Int64? = nil, spendLimit: OpenAI.CreateSpendLimitParams? = nil) {
            self.name = name
            self.scopes = scopes
            self.expiresInSeconds = expiresInSeconds
            self.spendLimit = spendLimit
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Update.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "member": .member
            case "owner": .owner
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .member: "member"
        case .owner: "owner"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts1.Organization.Projects.ServiceAccounts.Request.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case member
        case owner
        case other(String)
    }
}
