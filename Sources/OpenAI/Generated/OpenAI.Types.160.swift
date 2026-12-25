public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessProgramsUpdateParam: Hashable, Sendable, JSON.Coded {
        public var cyber: OpenAI.AccessProgramsUpdateParam.Cyber?

        public init(cyber: OpenAI.AccessProgramsUpdateParam.Cyber? = nil) {
            self.cyber = cyber
        }
    }
}

extension OpenAI.AccessProgramsUpdateParam {
    public enum Cyber: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case standard
        case daybreakBlue
        case daybreakRed
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "standard": .standard
                case "daybreak_blue": .daybreakBlue
                case "daybreak_red": .daybreakRed
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .standard: "standard"
            case .daybreakBlue: "daybreak_blue"
            case .daybreakRed: "daybreak_red"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateSessionAgentParam: Hashable, Sendable, JSON.Coded {
        public var tools: [OpenAI.AgentToolConfigParam]?
        public var model: String?
        public var reasoning: OpenAI.UpdateSessionReasoningParam?
        public var serviceTier: OpenAI.UpdateSessionAgentParam.ServiceTier?

        public init(
            tools: [OpenAI.AgentToolConfigParam]? = nil,
            model: String? = nil,
            reasoning: OpenAI.UpdateSessionReasoningParam? = nil,
            serviceTier: OpenAI.UpdateSessionAgentParam.ServiceTier? = nil
        ) {
            self.tools = tools
            self.model = model
            self.reasoning = reasoning
            self.serviceTier = serviceTier
        }
    }
}

extension OpenAI.UpdateSessionAgentParam {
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

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSessionResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.AgentResource]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.AgentResource], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}
