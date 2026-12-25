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

extension OpenAI.API.Agents {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var subagents: OpenAI.API.Agents.Sessions.Subagents { get }
            var artifacts: OpenAI.API.Agents.Sessions.Artifacts { get }
            var events: OpenAI.API.Agents.Sessions.Events { get }
            var items: OpenAI.API.Agents.Sessions.Items { get }
            var outcomes: OpenAI.API.Agents.Sessions.Outcomes { get }
            var traces: OpenAI.API.Agents.Sessions.Traces { get }
            var turns: OpenAI.API.Agents.Sessions.Turns { get }
            func list(_ query: OpenAI.API.Agents.Sessions.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.SessionListResource
            func create(_ request: OpenAI.API.Agents.Sessions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.SessionResource
            func get(sessionId: String) async throws(OpenAI.Failure) -> OpenAI.SessionResource
            func update(sessionId: String, _ request: OpenAI.API.Agents.Sessions.Request.Update) async throws(OpenAI.Failure) -> OpenAI.SessionResource
            func delete(sessionId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedSessionResource
        }
    }
}

extension OpenAI.API.Agents.Sessions: HTTP.Interface {}

extension OpenAI.API.Agents.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        HTTP.Query.form(OpenAI.API.Agents.Sessions.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/sessions"
        HTTP.Body.json(OpenAI.API.Agents.Sessions.Request.Create.self)
    }
}

extension OpenAI.API.Agents.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents/sessions"
        \.sessionId
    }
}

extension OpenAI.API.Agents.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/sessions"
        \.sessionId
        HTTP.Body.json(OpenAI.API.Agents.Sessions.Request.Update.self)
    }
}

extension OpenAI.API.Agents.Sessions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents/sessions"
        \.sessionId
    }
}

extension OpenAI.API.Agents.Sessions {
    public enum Request {}
}

extension OpenAI.API.Agents.Sessions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Sessions.Request.ListQuery.Order?
        public var after: String?
        public var agentId: String?
        public var metadata: [String: String]?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Sessions.Request.ListQuery.Order? = nil, after: String? = nil, agentId: String? = nil, metadata: [String: String]? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
            self.agentId = agentId
            self.metadata = metadata
        }
    }
}

extension OpenAI.API.Agents.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var environment: OpenAI.EnvironmentParam?
        public var events: [OpenAI.SessionInputParam]?
        public var expiresAfter: OpenAI.SessionExpirationParam?
        public var review: OpenAI.API.Agents.Sessions.Request.Create.Review?
        public var spendControl: OpenAI.SessionBudgetControlParams?
        public var metadata: [String: String]?
        public var agent: OpenAI.BetaSessionAgentParam?
        public var agentId: String?
        public var vaultIds: [String]?
        public var input: OpenAI.CreateSessionInputParam?
        public var accessPrograms: OpenAI.AccessProgramsParam2?
        public var promptCacheOptions: OpenAI.PromptCacheOptionsParam2?
        public var stream: Bool?
        public var streamOptions: OpenAI.SessionStreamOptionsParam?

        public init(
            environment: OpenAI.EnvironmentParam? = nil,
            events: [OpenAI.SessionInputParam]? = nil,
            expiresAfter: OpenAI.SessionExpirationParam? = nil,
            review: OpenAI.API.Agents.Sessions.Request.Create.Review? = nil,
            spendControl: OpenAI.SessionBudgetControlParams? = nil,
            metadata: [String: String]? = nil,
            agent: OpenAI.BetaSessionAgentParam? = nil,
            agentId: String? = nil,
            vaultIds: [String]? = nil,
            input: OpenAI.CreateSessionInputParam? = nil,
            accessPrograms: OpenAI.AccessProgramsParam2? = nil,
            promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
            stream: Bool? = nil,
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
            self.stream = stream
            self.streamOptions = streamOptions
        }
    }
}

extension OpenAI.API.Agents.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expiresAfter: OpenAI.SessionExpirationParam?
        public var accessPrograms: OpenAI.AccessProgramsUpdateParam?
        public var promptCacheOptions: OpenAI.PromptCacheOptionsParam2?
        public var vaultIds: [String]?
        public var review: OpenAI.API.Agents.Sessions.Request.Update.Review?
        public var spendControl: OpenAI.SessionBudgetControlParams?
        public var agent: OpenAI.UpdateSessionAgentParam?
        public var metadata: [String: String]?

        public init(
            expiresAfter: OpenAI.SessionExpirationParam? = nil,
            accessPrograms: OpenAI.AccessProgramsUpdateParam? = nil,
            promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
            vaultIds: [String]? = nil,
            review: OpenAI.API.Agents.Sessions.Request.Update.Review? = nil,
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

extension OpenAI.API.Agents.Sessions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Agents.Sessions.Request.Create {
    public enum Review: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case autoReview
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "auto_review": .autoReview
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .autoReview: "auto_review"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Agents.Sessions.Request.Update {
    public enum Review: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case autoReview
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "auto_review": .autoReview
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .autoReview: "auto_review"
            case .other(let value): value
            }
        }
    }
}
