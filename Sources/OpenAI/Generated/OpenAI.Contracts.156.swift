public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension OpenAI.API.Agents.Sessions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            var content: OpenAI.API.Agents.Sessions.Artifacts.Content { get }
            func list(sessionId: String, _ query: OpenAI.API.Agents.Sessions.Artifacts.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SessionArtifactListResource
            func get(sessionId: String, artifactId: String) async throws(OpenAI.Failure) -> OpenAI.SessionArtifactResource
            func delete(sessionId: String, artifactId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedSessionArtifactResource
        }
    }
}

extension OpenAI.API.Agents.Sessions.Artifacts: HTTP.Interface {}

extension OpenAI.API.Agents.Sessions.Artifacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "artifacts"
        HTTP.Query.form(OpenAI.API.Agents.Sessions.Artifacts.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Sessions.Artifacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
        "artifacts"
        \.artifactId
    }
}

extension OpenAI.API.Agents.Sessions.Artifacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents/sessions"
        \.sessionId
        "artifacts"
        \.artifactId
    }
}

extension OpenAI.API.Agents.Sessions.Artifacts {
    public enum Request {}
}

extension OpenAI.API.Agents.Sessions.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Sessions.Artifacts.Request.ListQuery.Order?
        public var after: String?
        public var environmentId: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Sessions.Artifacts.Request.ListQuery.Order? = nil, after: String? = nil, environmentId: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.environmentId = environmentId
        }
    }
}

extension OpenAI.API.Agents.Sessions.Artifacts.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}
