public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts4.Agents.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            var content: OpenAIContracts4.Agents.Sessions.Artifacts.Content { get }
            func list(sessionId: String, _ query: OpenAIContracts4.Agents.Sessions.Artifacts.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SessionArtifactListResource
            func get(sessionId: String, artifactId: String) async throws(OpenAI.Failure) -> OpenAI.SessionArtifactResource
            func delete(sessionId: String, artifactId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedSessionArtifactResource
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Artifacts: HTTP.Interface {}

extension OpenAIContracts4.Agents.Sessions.Artifacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "artifacts"
        HTTP.Query.form(OpenAIContracts4.Agents.Sessions.Artifacts.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Agents.Sessions.Artifacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "artifacts"
        \.artifactId
    }
}

extension OpenAIContracts4.Agents.Sessions.Artifacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents/sessions"
        \.sessionId
        "artifacts"
        \.artifactId
    }
}

extension OpenAIContracts4.Agents.Sessions.Artifacts {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Sessions.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Agents.Sessions.Artifacts.Request.ListQuery.Order?
        public var after: String?
        public var environmentId: String?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Agents.Sessions.Artifacts.Request.ListQuery.Order? = nil, after: String? = nil, environmentId: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.environmentId = environmentId
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Artifacts.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Sessions.Artifacts.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
