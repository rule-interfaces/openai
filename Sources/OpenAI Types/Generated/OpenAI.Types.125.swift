public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionAgentResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var model: String
        public var reasoning: OpenAI.ReasoningResource
        public var text: OpenAI.TextResource
        public var serviceTier: OpenAI.SessionAgentResource.ServiceTier
        public var tools: [OpenAI.AgentToolResource]
        public var multiAgent: OpenAI.MultiAgentConfigResource
        public var name: String?
        public var instructions: String?
        public var compaction: OpenAI.CompactionResource?
        public var experimental: OpenAI.ExperimentalConfigResource?

        public init(
            id: String,
            model: String,
            reasoning: OpenAI.ReasoningResource,
            text: OpenAI.TextResource,
            serviceTier: OpenAI.SessionAgentResource.ServiceTier,
            tools: [OpenAI.AgentToolResource],
            multiAgent: OpenAI.MultiAgentConfigResource,
            name: String? = nil,
            instructions: String? = nil,
            compaction: OpenAI.CompactionResource? = nil,
            experimental: OpenAI.ExperimentalConfigResource? = nil
        ) {
            self.id = id
            self.model = model
            self.reasoning = reasoning
            self.text = text
            self.serviceTier = serviceTier
            self.tools = tools
            self.multiAgent = multiAgent
            self.name = name
            self.instructions = instructions
            self.compaction = compaction
            self.experimental = experimental
        }
    }
}

extension OpenAI.SessionAgentResource.ServiceTier {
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

extension OpenAI.SessionAgentResource {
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
