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
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var automations: OpenAI.API.Agents.Automations { get }
            var environments: OpenAI.API.Agents.Environments { get }
            var historyStores: OpenAI.API.Agents.HistoryStores { get }
            var memoryStores: OpenAI.API.Agents.MemoryStores { get }
            var sessions: OpenAI.API.Agents.Sessions { get }
            func list(_ query: OpenAI.API.Agents.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.AgentListResource
            func create(_ request: OpenAI.API.Agents.Request.Create) async throws(OpenAI.Failure) -> OpenAI.AgentResource
            func get(agentId: String) async throws(OpenAI.Failure) -> OpenAI.AgentResource
            func update(agentId: String, _ request: OpenAI.API.Agents.Request.Update) async throws(OpenAI.Failure) -> OpenAI.AgentResource
            func delete(agentId: String) async throws(OpenAI.Failure) -> OpenAI.DeletedAgentResource
        }
    }
}

extension OpenAI.API.Agents: HTTP.Interface {}

extension OpenAI.API.Agents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents"
        HTTP.Query.form(OpenAI.API.Agents.Request.ListQuery.self)
    }
}

extension OpenAI.API.Agents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents"
        HTTP.Body.json(OpenAI.API.Agents.Request.Create.self)
    }
}

extension OpenAI.API.Agents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/agents"
        \.agentId
    }
}

extension OpenAI.API.Agents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents"
        \.agentId
        HTTP.Body.json(OpenAI.API.Agents.Request.Update.self)
    }
}

extension OpenAI.API.Agents.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/agents"
        \.agentId
    }
}

extension OpenAI.API.Agents {
    public enum Request {}
}

extension OpenAI.API.Agents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var order: OpenAI.API.Agents.Request.ListQuery.Order?
        public var after: String?

        public init(limit: Int64? = nil, order: OpenAI.API.Agents.Request.ListQuery.Order? = nil, after: String? = nil) {
            self.limit = limit
            self.order = order
            self.after = after
        }
    }
}

extension OpenAI.API.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var defaultEnvironment: OpenAI.AgentEnvironmentParam?
        public var experimental: OpenAI.ExperimentalConfigParam?
        public var metadata: [String: String]?
        public var name: String?
        public var reasoning: OpenAI.ReasoningParam?
        public var text: OpenAI.TextParam?
        public var serviceTier: OpenAI.API.Agents.Request.Create.ServiceTier?
        public var instructions: String?
        public var tools: [OpenAI.PersistedAgentToolConfigParam]?
        public var multiAgent: OpenAI.MultiAgentConfigCurrentParam?
        public var compaction: OpenAI.CompactionParam?

        public init(
            model: String,
            defaultEnvironment: OpenAI.AgentEnvironmentParam? = nil,
            experimental: OpenAI.ExperimentalConfigParam? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            reasoning: OpenAI.ReasoningParam? = nil,
            text: OpenAI.TextParam? = nil,
            serviceTier: OpenAI.API.Agents.Request.Create.ServiceTier? = nil,
            instructions: String? = nil,
            tools: [OpenAI.PersistedAgentToolConfigParam]? = nil,
            multiAgent: OpenAI.MultiAgentConfigCurrentParam? = nil,
            compaction: OpenAI.CompactionParam? = nil
        ) {
            self.model = model
            self.defaultEnvironment = defaultEnvironment
            self.experimental = experimental
            self.metadata = metadata
            self.name = name
            self.reasoning = reasoning
            self.text = text
            self.serviceTier = serviceTier
            self.instructions = instructions
            self.tools = tools
            self.multiAgent = multiAgent
            self.compaction = compaction
        }
    }
}

extension OpenAI.API.Agents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var experimental: OpenAI.ExperimentalConfigOverridesParam?
        public var model: String?
        public var reasoning: OpenAI.ReasoningParam?
        public var text: OpenAI.TextParam?
        public var serviceTier: OpenAI.API.Agents.Request.Update.ServiceTier?
        public var instructions: String?
        public var multiAgent: OpenAI.MultiAgentConfigCurrentParam?
        public var compaction: OpenAI.CompactionParam?
        public var defaultEnvironment: OpenAI.AgentEnvironmentParam?
        public var metadata: [String: String]?
        public var name: String?
        public var tools: [OpenAI.PersistedAgentToolConfigParam]?

        public init(
            experimental: OpenAI.ExperimentalConfigOverridesParam? = nil,
            model: String? = nil,
            reasoning: OpenAI.ReasoningParam? = nil,
            text: OpenAI.TextParam? = nil,
            serviceTier: OpenAI.API.Agents.Request.Update.ServiceTier? = nil,
            instructions: String? = nil,
            multiAgent: OpenAI.MultiAgentConfigCurrentParam? = nil,
            compaction: OpenAI.CompactionParam? = nil,
            defaultEnvironment: OpenAI.AgentEnvironmentParam? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            tools: [OpenAI.PersistedAgentToolConfigParam]? = nil
        ) {
            self.experimental = experimental
            self.model = model
            self.reasoning = reasoning
            self.text = text
            self.serviceTier = serviceTier
            self.instructions = instructions
            self.multiAgent = multiAgent
            self.compaction = compaction
            self.defaultEnvironment = defaultEnvironment
            self.metadata = metadata
            self.name = name
            self.tools = tools
        }
    }
}

extension OpenAI.API.Agents.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case asc
        case desc
    }
}

extension OpenAI.API.Agents.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case `default`
        case flex
        case priority
        case fast
        case ultrafast
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "default": .`default`
                case "flex": .flex
                case "priority": .priority
                case "fast": .fast
                case "ultrafast": .ultrafast
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .`default`: "default"
            case .flex: "flex"
            case .priority: "priority"
            case .fast: "fast"
            case .ultrafast: "ultrafast"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Agents.Request.Update {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case `default`
        case flex
        case priority
        case fast
        case ultrafast
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "default": .`default`
                case "flex": .flex
                case "priority": .priority
                case "fast": .fast
                case "ultrafast": .ultrafast
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .`default`: "default"
            case .flex: "flex"
            case .priority: "priority"
            case .fast: "fast"
            case .ultrafast: "ultrafast"
            case .other(let value): value
            }
        }
    }
}
