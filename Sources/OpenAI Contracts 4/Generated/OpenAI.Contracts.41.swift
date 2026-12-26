public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts4.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var subagents: OpenAIContracts4.Agents.Sessions.Subagents { get }
            var artifacts: OpenAIContracts4.Agents.Sessions.Artifacts { get }
            var events: OpenAIContracts4.Agents.Sessions.Events { get }
            var items: OpenAIContracts4.Agents.Sessions.Items { get }
            var outcomes: OpenAIContracts4.Agents.Sessions.Outcomes { get }
            var traces: OpenAIContracts4.Agents.Sessions.Traces { get }
            var turns: OpenAIContracts4.Agents.Sessions.Turns { get }
            func list(_ query: OpenAIContracts4.Agents.Sessions.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SessionListResource
            func createStream(_ request: OpenAIContracts4.Agents.Sessions.Request.Create) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.SessionEvent, OpenAI.Failure>
            func create(_ request: OpenAIContracts4.Agents.Sessions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.SessionResource
            func get(sessionId: String) async throws(OpenAI.Failure) -> OpenAI.SessionResource
            func update(sessionId: String, _ request: OpenAIContracts4.Agents.Sessions.Request.Update) async throws(OpenAI.Failure) -> OpenAI.SessionResource
            func delete(sessionId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedSessionResource
        }
    }
}

extension OpenAIContracts4.Agents.Sessions: HTTP.Interface {}

extension OpenAIContracts4.Agents.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        HTTP.Query.form(OpenAIContracts4.Agents.Sessions.Request.ListQuery.self)
    }
}

extension OpenAIContracts4.Agents.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/sessions"
        HTTP.Body.json(OpenAIContracts4.Agents.Sessions.Request.Create.self, marking: "stream", as: false)
    }
}

extension OpenAIContracts4.Agents.Sessions.CreateStream: HTTP.Streaming {
    public typealias Part = OpenAI.SessionEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/sessions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OpenAIContracts4.Agents.Sessions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension OpenAIContracts4.Agents.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
    }
}

extension OpenAIContracts4.Agents.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/sessions"
        \.sessionId
        HTTP.Body.json(OpenAIContracts4.Agents.Sessions.Request.Update.self)
    }
}

extension OpenAIContracts4.Agents.Sessions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents/sessions"
        \.sessionId
    }
}

extension OpenAIContracts4.Agents.Sessions {
    public enum Request {}
}

extension OpenAIContracts4.Agents.Sessions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAIContracts4.Agents.Sessions.Request.ListQuery.Order?
        public var after: String?
        public var agentId: String?
        public var metadata: [String: String]?

        public init(limit: Int64? = nil, order: OpenAIContracts4.Agents.Sessions.Request.ListQuery.Order? = nil, after: String? = nil, agentId: String? = nil, metadata: [String: String]? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.agentId = agentId
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var environment: OpenAI.EnvironmentParam?
        public var events: [OpenAI.SessionInputParam]?
        public var expiresAfter: OpenAI.SessionExpirationParam?
        public var review: OpenAIContracts4.Agents.Sessions.Request.Create.Review?
        public var spendControl: OpenAI.SessionBudgetControlParams?
        public var metadata: [String: String]?
        public var agent: OpenAI.BetaSessionAgentParam?
        public var agentId: String?
        public var vaultIds: [String]?
        public var input: OpenAI.CreateSessionInputParam?
        public var accessPrograms: OpenAI.AccessProgramsParam2?
        public var promptCacheOptions: OpenAI.PromptCacheOptionsParam2?
        public var streamOptions: OpenAI.SessionStreamOptionsParam?

        public init(
            environment: OpenAI.EnvironmentParam? = nil,
            events: [OpenAI.SessionInputParam]? = nil,
            expiresAfter: OpenAI.SessionExpirationParam? = nil,
            review: OpenAIContracts4.Agents.Sessions.Request.Create.Review? = nil,
            spendControl: OpenAI.SessionBudgetControlParams? = nil,
            metadata: [String: String]? = nil,
            agent: OpenAI.BetaSessionAgentParam? = nil,
            agentId: String? = nil,
            vaultIds: [String]? = nil,
            input: OpenAI.CreateSessionInputParam? = nil,
            accessPrograms: OpenAI.AccessProgramsParam2? = nil,
            promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
            streamOptions: OpenAI.SessionStreamOptionsParam? = nil
        ) {
            self.environment = environment
            self.events = events
            self.expiresAfter = expiresAfter
            self.review = review
            self.spendControl = spendControl
            self.metadata = metadata
            self.agent = agent
            self.agentId = agentId
            self.vaultIds = vaultIds
            self.input = input
            self.accessPrograms = accessPrograms
            self.promptCacheOptions = promptCacheOptions
            self.streamOptions = streamOptions
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expiresAfter: OpenAI.SessionExpirationParam?
        public var accessPrograms: OpenAI.AccessProgramsUpdateParam?
        public var promptCacheOptions: OpenAI.PromptCacheOptionsParam2?
        public var vaultIds: [String]?
        public var review: OpenAIContracts4.Agents.Sessions.Request.Update.Review?
        public var spendControl: OpenAI.SessionBudgetControlParams?
        public var agent: OpenAI.UpdateSessionAgentParam?
        public var metadata: [String: String]?

        public init(
            expiresAfter: OpenAI.SessionExpirationParam? = nil,
            accessPrograms: OpenAI.AccessProgramsUpdateParam? = nil,
            promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
            vaultIds: [String]? = nil,
            review: OpenAIContracts4.Agents.Sessions.Request.Update.Review? = nil,
            spendControl: OpenAI.SessionBudgetControlParams? = nil,
            agent: OpenAI.UpdateSessionAgentParam? = nil,
            metadata: [String: String]? = nil
        ) {
            self.expiresAfter = expiresAfter
            self.accessPrograms = accessPrograms
            self.promptCacheOptions = promptCacheOptions
            self.vaultIds = vaultIds
            self.review = review
            self.spendControl = spendControl
            self.agent = agent
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Agents.Sessions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenAIContracts4.Agents.Sessions.Request.Create.Review {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto_review": .autoReview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .autoReview: "auto_review"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Request.Create {
    public enum Review: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case autoReview
        case other(String)
    }
}

extension OpenAIContracts4.Agents.Sessions.Request.Update.Review {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto_review": .autoReview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .autoReview: "auto_review"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Request.Update {
    public enum Review: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case autoReview
        case other(String)
    }
}
