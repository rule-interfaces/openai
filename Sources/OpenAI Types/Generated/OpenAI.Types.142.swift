public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionAgentConfigParam: Hashable, Sendable, JSON.Coded {
        public var experimental: OpenAI.ExperimentalConfigOverridesParam?
        public var model: String?
        public var reasoning: OpenAI.ReasoningParam?
        public var text: OpenAI.TextParam?
        public var serviceTier: OpenAI.SessionAgentConfigParam.ServiceTier?
        public var instructions: String?
        public var multiAgent: OpenAI.MultiAgentConfigCurrentParam?
        public var compaction: OpenAI.CompactionParam?
        public var tools: [OpenAI.AgentToolConfigParam]?

        public init(
            experimental: OpenAI.ExperimentalConfigOverridesParam? = nil,
            model: String? = nil,
            reasoning: OpenAI.ReasoningParam? = nil,
            text: OpenAI.TextParam? = nil,
            serviceTier: OpenAI.SessionAgentConfigParam.ServiceTier? = nil,
            instructions: String? = nil,
            multiAgent: OpenAI.MultiAgentConfigCurrentParam? = nil,
            compaction: OpenAI.CompactionParam? = nil,
            tools: [OpenAI.AgentToolConfigParam]? = nil
        ) {
            self.experimental = experimental
            self.model = model
            self.reasoning = reasoning
            self.text = text
            self.serviceTier = serviceTier
            self.instructions = instructions
            self.multiAgent = multiAgent
            self.compaction = compaction
            self.tools = tools
        }
    }
}

extension OpenAI.SessionAgentConfigParam.ServiceTier {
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

extension OpenAI.SessionAgentConfigParam {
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
