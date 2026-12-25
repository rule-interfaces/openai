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

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdminApiKeys: AdminApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Organization.AdminApiKeys.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ApiKeyList
            func create(_ request: OpenAI.API.Organization.AdminApiKeys.Request.Create) async throws(OpenAI.Failure) -> OpenAI.AdminApiKeyCreateResponse
            func get(keyId: String) async throws(OpenAI.Failure) -> OpenAI.AdminApiKey
            func delete(keyId: String) async throws(OpenAI.Failure) -> OpenAI.API.Organization.AdminApiKeys.Reply.Delete
        }
    }
}

extension OpenAI.API.Organization.AdminApiKeys: HTTP.Interface {}

extension OpenAI.API.Organization.AdminApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/admin_api_keys"
        HTTP.Query.form(OpenAI.API.Organization.AdminApiKeys.Request.ListQuery.self)
    }
}

extension OpenAI.API.Organization.AdminApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/admin_api_keys"
        HTTP.Body.json(OpenAI.API.Organization.AdminApiKeys.Request.Create.self)
    }
}

extension OpenAI.API.Organization.AdminApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/admin_api_keys"
        \.keyId
    }
}

extension OpenAI.API.Organization.AdminApiKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/admin_api_keys"
        \.keyId
    }
}

extension OpenAI.API.Organization.AdminApiKeys {
    public enum Request {}
}

extension OpenAI.API.Organization.AdminApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var order: OpenAI.API.Organization.AdminApiKeys.Request.ListQuery.Order?
        public var limit: Int64?

        public init(after: String? = nil, order: OpenAI.API.Organization.AdminApiKeys.Request.ListQuery.Order? = nil, limit: Int64? = nil) {
            self.after = after
            self.order = order
            self.limit = limit
        }
    }
}

extension OpenAI.API.Organization.AdminApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var expiresInSeconds: Int64?

        public init(name: String, expiresInSeconds: Int64? = nil) {
            self.name = name
            self.expiresInSeconds = expiresInSeconds
        }
    }
}

extension OpenAI.API.Organization.AdminApiKeys {
    public enum Reply {}
}

extension OpenAI.API.Organization.AdminApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI.API.Organization.AdminApiKeys.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
