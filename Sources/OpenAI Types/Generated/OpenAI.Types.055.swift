public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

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

extension OpenAI.UpdateSessionAgentParam.ServiceTier {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAI.UpdateSessionAgentParam {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case flex
        case priority
        case fast
        case ultrafast
        case other(String)
    }
}
