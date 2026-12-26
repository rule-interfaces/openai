public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts4.Agents.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func get(environmentId: String, _ query: OpenAIContracts4.Agents.Environments.Files.Request.GetQuery) async throws(OpenAI.Failure) -> OpenAI.EnvironmentFileListResource
            func update(environmentId: String, _ request: OpenAI.HostedEnvironmentFileParam) async throws(OpenAI.Failure) -> OpenAI.EnvironmentFileResource
        }
    }
}

extension OpenAIContracts4.Agents.Environments.Files: HTTP.Interface {}

extension OpenAIContracts4.Agents.Environments.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/agents/environments/templates/{}")
        "v1/agents/environments"
        \.environmentId
        "files"
        HTTP.Query.form(OpenAIContracts4.Agents.Environments.Files.Request.GetQuery.self)
    }
}

extension OpenAIContracts4.Agents.Environments.Files.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/agents/environments/templates/{}")
        "v1/agents/environments"
        \.environmentId
        "files"
        HTTP.Body.json(OpenAI.HostedEnvironmentFileParam.self)
    }
}

extension OpenAIContracts4.Agents.Environments.Files {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Environments.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var path: String?
        public var limit: Int64?
        public var order: OpenAIContracts4.Agents.Environments.Files.Request.GetQuery.Order?
        public var page: String?

        public init(path: String? = nil, limit: Int64? = nil, order: OpenAIContracts4.Agents.Environments.Files.Request.GetQuery.Order? = nil, page: String? = nil) {
            self.path = path
            self.limit = limit
            self.order = order
            self.page = page
        }
    }
}

extension OpenAIContracts4.Agents.Environments.Files.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Environments.Files.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
