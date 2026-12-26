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
public import OpenAI_Types_5

extension OpenAIContracts4.Vaults {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func list(vaultId: String, _ query: OpenAIContracts4.Vaults.Credentials.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialListResource
            func create(vaultId: String, _ request: OpenAIContracts4.Vaults.Credentials.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource
            func get(vaultId: String, credentialId: String) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource
            func update(vaultId: String, credentialId: String, _ request: OpenAIContracts4.Vaults.Credentials.Request.Update) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource
            func delete(vaultId: String, credentialId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedVaultCredentialResource
        }
    }
}

extension OpenAIContracts4.Vaults.Credentials: HTTP.Interface {}

extension OpenAIContracts4.Vaults.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vaults"
        \.vaultId
        "credentials"
        HTTP.Query.form(OpenAIContracts4.Vaults.Credentials.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Vaults.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vaults"
        \.vaultId
        "credentials"
        HTTP.Body.json(OpenAIContracts4.Vaults.Credentials.Request.Create.self)
    }
}

extension OpenAIContracts4.Vaults.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vaults"
        \.vaultId
        "credentials"
        \.credentialId
    }
}

extension OpenAIContracts4.Vaults.Credentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vaults"
        \.vaultId
        "credentials"
        \.credentialId
        HTTP.Body.json(OpenAIContracts4.Vaults.Credentials.Request.Update.self)
    }
}

extension OpenAIContracts4.Vaults.Credentials.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vaults"
        \.vaultId
        "credentials"
        \.credentialId
    }
}

extension OpenAIContracts4.Vaults.Credentials {
    public enum Request {}
}

extension OpenAIContracts4.Vaults.Credentials.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Vaults.Credentials.Request.ListQuery.Order?
        public var after: String?
        public var metadata: [String: String]?
        public var status: OpenAI.VaultStatusFilterParamIndexedForm?

        public init(
            limit: Int64? = nil,
            order: OpenAIContracts4.Vaults.Credentials.Request.ListQuery.Order? = nil,
            after: String? = nil,
            metadata: [String: String]? = nil,
            status: OpenAI.VaultStatusFilterParamIndexedForm? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.metadata = metadata
            self.status = status
        }
    }
}

extension OpenAIContracts4.Vaults.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var auth: OpenAI.CreateVaultCredentialAuthParam
        public var metadata: [String: String]?

        public init(name: String, auth: OpenAI.CreateVaultCredentialAuthParam, metadata: [String: String]? = nil) {
            self.name = name
            self.auth = auth
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts4.Vaults.Credentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var auth: OpenAI.RotateVaultCredentialAuthParam?
        public var metadata: [String: String]?

        public init(auth: OpenAI.RotateVaultCredentialAuthParam? = nil, metadata: [String: String]? = nil) {
            self.auth = auth
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts4.Vaults.Credentials.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Vaults.Credentials.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
