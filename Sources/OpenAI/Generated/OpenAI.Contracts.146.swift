import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Agents {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            var files: OpenAI.API.Agents.Environments.Files { get }
            var templates: OpenAI.API.Agents.Environments.Templates { get }
            func list(_ query: OpenAI.API.Agents.Environments.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.AgentEnvironmentListResource
            func create(
                _ headers: OpenAI.API.Agents.Environments.Request.CreateHeaders,
                _ request: OpenAI.API.Agents.Environments.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.PublicEnvironmentResource
            func get(environmentId: String) async throws(OpenAI.Failure) -> OpenAI.PublicEnvironmentResource
        }
    }
}

extension OpenAI.API.Agents.Environments: HTTP.Interface {}

extension OpenAI.API.Agents.Environments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/environments"
        HTTP.Query.form(OpenAI.API.Agents.Environments.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Environments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/environments"
        HTTP.Header.record(OpenAI.API.Agents.Environments.Request.CreateHeaders.self)
        HTTP.Body.json(OpenAI.API.Agents.Environments.Request.Create.self)
    }
}

extension OpenAI.API.Agents.Environments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/environments"
        \.environmentId
    }
}

extension OpenAI.API.Agents.Environments {
    public enum Request {}
}

extension OpenAI.API.Agents.Environments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Environments.Request.ListQuery.Order?
        public var after: String?
        public var type: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Environments.Request.ListQuery.Order? = nil, after: String? = nil, type: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.type = type
        }
    }
}

extension OpenAI.API.Agents.Environments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }

        public static var names: [String] { ["Idempotency-Key"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(idempotencyKey: values.idempotencyKey)
        }

        public var values: Values { .init(idempotencyKey: idempotencyKey) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("Idempotency-Key")
            public var idempotencyKey: String?

            public init(idempotencyKey: String? = nil) {
                self.idempotencyKey = idempotencyKey
            }
        }
    }
}

extension OpenAI.API.Agents.Environments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var environment: OpenAI.CreateEnvironmentParamOpenaiHosted
        public var vaultIds: [String]?

        public init(environment: OpenAI.CreateEnvironmentParamOpenaiHosted, vaultIds: [String]? = nil) {
            self.environment = environment
            self.vaultIds = vaultIds
        }
    }
}

extension OpenAI.API.Agents.Environments.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
