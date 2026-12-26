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

extension OpenAIContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vaults: Vaults.Interface, Sendable {
        public protocol Interface {
            var credentials: OpenAIContracts4.Vaults.Credentials { get }
            func list(_ query: OpenAIContracts4.Vaults.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.VaultListResource
            func create(_ request: OpenAIContracts4.Vaults.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VaultResource
            func get(vaultId: String) async throws(OpenAI.Failure) -> OpenAI.VaultResource
            func update(vaultId: String, _ request: OpenAIContracts4.Vaults.Request.Update) async throws(OpenAI.Failure) -> OpenAI.VaultResource
            func delete(vaultId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedVaultResource
        }
    }
}

extension OpenAIContracts4.Vaults: HTTP.Interface {}

extension OpenAIContracts4.Vaults.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vaults"
        HTTP.Query.form(OpenAIContracts4.Vaults.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Vaults.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vaults"
        HTTP.Body.json(OpenAIContracts4.Vaults.Request.Create.self)
    }
}

extension OpenAIContracts4.Vaults.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vaults"
        \.vaultId
    }
}

extension OpenAIContracts4.Vaults.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vaults"
        \.vaultId
        HTTP.Body.json(OpenAIContracts4.Vaults.Request.Update.self)
    }
}

extension OpenAIContracts4.Vaults.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vaults"
        \.vaultId
    }
}

extension OpenAIContracts4.Vaults {
    public enum Request {}
}

extension OpenAIContracts4.Vaults.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Vaults.Request.ListQuery.Order?
        public var after: String?
        public var metadata: [String: String]?
        public var status: OpenAI.VaultStatusFilterParamIndexedForm?

        public init(
            limit: Int64? = nil,
            order: OpenAIContracts4.Vaults.Request.ListQuery.Order? = nil,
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

extension OpenAIContracts4.Vaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var metadata: [String: String]?

        public init(name: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts4.Vaults.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?
        public var name: String?

        public init(metadata: [String: String]? = nil, name: String? = nil) {
            self.metadata = metadata
            self.name = name
        }
    }
}

extension OpenAIContracts4.Vaults.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Vaults.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
