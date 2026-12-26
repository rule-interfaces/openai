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
public import OpenAI_Types_3

extension OpenAIContracts1.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdminApiKeys: AdminApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAIContracts1.Organization.AdminApiKeys.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.ApiKeyList
            func create(_ request: OpenAIContracts1.Organization.AdminApiKeys.Request.Create) async throws(OpenAI.Failure) -> OpenAI.AdminApiKeyCreateResponse
            func get(keyId: String) async throws(OpenAI.Failure) -> OpenAI.AdminApiKey
            func delete(keyId: String) async throws(OpenAI.Failure) -> OpenAIContracts1.Organization.AdminApiKeys.Reply.Delete
        }
    }
}

extension OpenAIContracts1.Organization.AdminApiKeys: HTTP.Interface {}

extension OpenAIContracts1.Organization.AdminApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/admin_api_keys"
        HTTP.Query.form(OpenAIContracts1.Organization.AdminApiKeys.Request.ListQuery.self)
    }
}

extension OpenAIContracts1.Organization.AdminApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization/admin_api_keys"
        HTTP.Body.json(OpenAIContracts1.Organization.AdminApiKeys.Request.Create.self)
    }
}

extension OpenAIContracts1.Organization.AdminApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization/admin_api_keys"
        \.keyId
    }
}

extension OpenAIContracts1.Organization.AdminApiKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization/admin_api_keys"
        \.keyId
    }
}

extension OpenAIContracts1.Organization.AdminApiKeys {
    public enum Request {}
}

extension OpenAIContracts1.Organization.AdminApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var order: OpenAIContracts1.Organization.AdminApiKeys.Request.ListQuery.Order?
        public var limit: Int64?

        public init(after: String? = nil, order: OpenAIContracts1.Organization.AdminApiKeys.Request.ListQuery.Order? = nil, limit: Int64? = nil) {
            self.after = after
            self.order = order
            self.limit = limit
        }
    }
}

extension OpenAIContracts1.Organization.AdminApiKeys.Request {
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

extension OpenAIContracts1.Organization.AdminApiKeys {
    public enum Reply {}
}

extension OpenAIContracts1.Organization.AdminApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAIContracts1.Organization.AdminApiKeys.Reply.Delete.Object
        public var deleted: Bool

        public init(id: String, deleted: Bool) {
            self.id = id
            self.deleted = deleted
            self.object = .organizationAdminApiKeyDeleted
        }

        private init(id: String, object: OpenAIContracts1.Organization.AdminApiKeys.Reply.Delete.Object, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAIContracts1.Organization.AdminApiKeys.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.AdminApiKeys.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts1.Organization.AdminApiKeys.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension OpenAIContracts1.Organization.AdminApiKeys.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationAdminApiKeyDeleted = "organization.admin_api_key.deleted"
    }
}
