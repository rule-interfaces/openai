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

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vaults: Vaults.Interface, Sendable {
        public protocol Interface {
            var credentials: OpenAI.API.Vaults.Credentials { get }
            func list(_ query: OpenAI.API.Vaults.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.VaultListResource
            func create(_ request: OpenAI.API.Vaults.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VaultResource
            func get(vaultId: String) async throws(OpenAI.Failure) -> OpenAI.VaultResource
            func update(vaultId: String, _ request: OpenAI.API.Vaults.Request.Update) async throws(OpenAI.Failure) -> OpenAI.VaultResource
            func delete(vaultId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedVaultResource
        }
    }
}

extension OpenAI.API.Vaults: HTTP.Interface {}

extension OpenAI.API.Vaults.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vaults"
        HTTP.Query.form(OpenAI.API.Vaults.Request.ListQuery.self)
    }
}

extension OpenAI.API.Vaults.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vaults"
        HTTP.Body.json(OpenAI.API.Vaults.Request.Create.self)
    }
}

extension OpenAI.API.Vaults.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/vaults"
        \.vaultId
    }
}

extension OpenAI.API.Vaults.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/vaults"
        \.vaultId
        HTTP.Body.json(OpenAI.API.Vaults.Request.Update.self)
    }
}

extension OpenAI.API.Vaults.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/vaults"
        \.vaultId
    }
}

extension OpenAI.API.Vaults {
    public enum Request {}
}

extension OpenAI.API.Vaults.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Vaults.Request.ListQuery.Order?
        public var after: String?
        public var metadata: [String: String]?
        public var status: OpenAI.API.Vaults.Request.ListQuery.Status?

        public init(
            limit: Int64? = nil,
            order: OpenAI.API.Vaults.Request.ListQuery.Order? = nil,
            after: String? = nil,
            metadata: [String: String]? = nil,
            status: OpenAI.API.Vaults.Request.ListQuery.Status? = nil
        ) {
            self.limit = limit
            self.order = order
            self.after = after
            self.metadata = metadata
            self.status = status
        }
    }
}

extension OpenAI.API.Vaults.Request {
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

extension OpenAI.API.Vaults.Request {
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

extension OpenAI.API.Vaults.Request.ListQuery.Status {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case active
        case archived
    }
}

extension OpenAI.API.Vaults.Request.ListQuery.Status {
    public enum List: String, Hashable, Sendable, Form.Coded {
        case active
        case archived
    }
}

extension OpenAI.API.Vaults.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Vaults.Request.ListQuery {
    public indirect enum Status: Hashable, Sendable, Form.Coded {
        case choice(OpenAI.API.Vaults.Request.ListQuery.Status.Choice)
        case list([OpenAI.API.Vaults.Request.ListQuery.Status.List])
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Vaults.Request.ListQuery.Status.Choice.fields, node) { return .choice(value) }
                    if let value = OpenAI.read(Form.Array(OpenAI.API.Vaults.Request.ListQuery.Status.List.fields), node) { return .list(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.API.Vaults.Request.ListQuery.Status.Choice.fields.serialize(value, into: &node)
                    case .list(let value): try Form.Array(OpenAI.API.Vaults.Request.ListQuery.Status.List.fields).serialize(value, into: &node)
                    }
                }
            )
        }
    }
}
