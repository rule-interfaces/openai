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
public import OpenAI_Types
public import OpenAI_Types_5

extension OpenAIContracts4.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            var files: OpenAIContracts4.Agents.Environments.Files { get }
            var templates: OpenAIContracts4.Agents.Environments.Templates { get }
            func list(_ query: OpenAIContracts4.Agents.Environments.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.AgentEnvironmentListResource
            func create(
                _ headers: OpenAIContracts4.Agents.Environments.Request.CreateHeaders,
                _ request: OpenAIContracts4.Agents.Environments.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.PublicEnvironmentResource
            func get(environmentId: String) async throws(OpenAI.Failure) -> OpenAI.PublicEnvironmentResource
        }
    }
}

extension OpenAIContracts4.Agents.Environments: HTTP.Interface {}

extension OpenAIContracts4.Agents.Environments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/environments"
        HTTP.Query.form(OpenAIContracts4.Agents.Environments.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Agents.Environments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/environments"
        HTTP.Header.record(OpenAIContracts4.Agents.Environments.Request.CreateHeaders.self)
        HTTP.Body.json(OpenAIContracts4.Agents.Environments.Request.Create.self)
    }
}

extension OpenAIContracts4.Agents.Environments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/agents/environments/templates")
        "v1/agents/environments"
        \.environmentId
    }
}

extension OpenAIContracts4.Agents.Environments {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Environments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Agents.Environments.Request.ListQuery.Order?
        public var after: String?
        public var type: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Agents.Environments.Request.ListQuery.Order? = nil, after: String? = nil, type: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.type = type
        }
    }
}

extension OpenAIContracts4.Agents.Environments.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension OpenAIContracts4.Agents.Environments.Request {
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

extension OpenAIContracts4.Agents.Environments.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Environments.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts4.Agents.Environments.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts4.Agents.Environments.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
