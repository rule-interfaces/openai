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

extension OpenAI.API.Vaults {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func list(vaultId: String, _ query: OpenAI.API.Vaults.Credentials.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialListResource
            func create(vaultId: String, _ request: OpenAI.API.Vaults.Credentials.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource
            func get(vaultId: String, credentialId: String) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource
            func update(vaultId: String, credentialId: String, _ request: OpenAI.API.Vaults.Credentials.Request.Update) async throws(OpenAI.Failure) -> OpenAI.VaultCredentialResource
            func delete(vaultId: String, credentialId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedVaultCredentialResource
        }
    }
}

extension OpenAI.API.Vaults.Credentials: HTTP.Interface {}

extension OpenAI.API.Vaults.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vaults"
        \.vaultId
        "credentials"
        HTTP.Query.form(OpenAI.API.Vaults.Credentials.Request.ListQuery.self)
    }
}

extension OpenAI.API.Vaults.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vaults"
        \.vaultId
        "credentials"
        HTTP.Body.json(OpenAI.API.Vaults.Credentials.Request.Create.self)
    }
}

extension OpenAI.API.Vaults.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vaults"
        \.vaultId
        "credentials"
        \.credentialId
    }
}

extension OpenAI.API.Vaults.Credentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vaults"
        \.vaultId
        "credentials"
        \.credentialId
        HTTP.Body.json(OpenAI.API.Vaults.Credentials.Request.Update.self)
    }
}

extension OpenAI.API.Vaults.Credentials.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vaults"
        \.vaultId
        "credentials"
        \.credentialId
    }
}

extension OpenAI.API.Vaults.Credentials {
    public enum Request {}
}

extension OpenAI.API.Vaults.Credentials.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Vaults.Credentials.Request.ListQuery.Order?
        public var after: String?
        public var metadata: [String: String]?
        public var status: OpenAI.API.Vaults.Credentials.Request.ListQuery.Status?

        public init(
            limit: Int64? = nil,
            order: OpenAI.API.Vaults.Credentials.Request.ListQuery.Order? = nil,
            after: String? = nil,
            metadata: [String: String]? = nil,
            status: OpenAI.API.Vaults.Credentials.Request.ListQuery.Status? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.metadata = metadata
            self.status = status
        }
    }
}

extension OpenAI.API.Vaults.Credentials.Request {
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

extension OpenAI.API.Vaults.Credentials.Request {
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

extension OpenAI.API.Vaults.Credentials.Request.ListQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case active
        case archived
    }
}

extension OpenAI.API.Vaults.Credentials.Request.ListQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded {
        case active
        case archived
    }
}

extension OpenAI.API.Vaults.Credentials.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Vaults.Credentials.Request.ListQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(OpenAI.API.Vaults.Credentials.Request.ListQuery.Status.Choice)
        case list([OpenAI.API.Vaults.Credentials.Request.ListQuery.Status.List])
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Vaults.Credentials.Request.ListQuery.Status.Choice.fields, node) { return .choice(value) }
                    if let value = OpenAI.read(Form.Array(OpenAI.API.Vaults.Credentials.Request.ListQuery.Status.List.fields), node) { return .list(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.API.Vaults.Credentials.Request.ListQuery.Status.Choice.fields.serialize(value, into: &node)
                    case .list(let value): try Form.Array(OpenAI.API.Vaults.Credentials.Request.ListQuery.Status.List.fields).serialize(value, into: &node)
                    }
                }
            )
        }
    }
}
