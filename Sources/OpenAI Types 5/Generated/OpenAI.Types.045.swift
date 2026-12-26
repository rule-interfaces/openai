public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.AgentResource.Object
        public var createdAt: Int64
        public var updatedAt: Int64
        public var metadata: [String: String]
        public var model: String
        public var reasoning: OpenAI.ReasoningResource
        public var text: OpenAI.TextResource
        public var serviceTier: OpenAI.AgentResource.ServiceTier
        public var tools: [OpenAI.PersistedAgentToolResource]
        public var multiAgent: OpenAI.MultiAgentConfigResource
        public var name: String?
        public var defaultEnvironment: OpenAI.AgentEnvironmentResource?
        public var instructions: String?
        public var compaction: OpenAI.CompactionResource?
        public var experimental: OpenAI.ExperimentalConfigResource?

        public init(
            id: String,
            createdAt: Int64,
            updatedAt: Int64,
            metadata: [String: String],
            model: String,
            reasoning: OpenAI.ReasoningResource,
            text: OpenAI.TextResource,
            serviceTier: OpenAI.AgentResource.ServiceTier,
            tools: [OpenAI.PersistedAgentToolResource],
            multiAgent: OpenAI.MultiAgentConfigResource,
            name: String? = nil,
            defaultEnvironment: OpenAI.AgentEnvironmentResource? = nil,
            instructions: String? = nil,
            compaction: OpenAI.CompactionResource? = nil,
            experimental: OpenAI.ExperimentalConfigResource? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.model = model
            self.reasoning = reasoning
            self.text = text
            self.serviceTier = serviceTier
            self.tools = tools
            self.multiAgent = multiAgent
            self.name = name
            self.defaultEnvironment = defaultEnvironment
            self.instructions = instructions
            self.compaction = compaction
            self.experimental = experimental
            self.object = .agent
        }

        private init(
            id: String,
            object: OpenAI.AgentResource.Object,
            createdAt: Int64,
            updatedAt: Int64,
            metadata: [String: String],
            model: String,
            reasoning: OpenAI.ReasoningResource,
            text: OpenAI.TextResource,
            serviceTier: OpenAI.AgentResource.ServiceTier,
            tools: [OpenAI.PersistedAgentToolResource],
            multiAgent: OpenAI.MultiAgentConfigResource,
            name: String?,
            defaultEnvironment: OpenAI.AgentEnvironmentResource?,
            instructions: String?,
            compaction: OpenAI.CompactionResource?,
            experimental: OpenAI.ExperimentalConfigResource?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.metadata = metadata
            self.model = model
            self.reasoning = reasoning
            self.text = text
            self.serviceTier = serviceTier
            self.tools = tools
            self.multiAgent = multiAgent
            self.name = name
            self.defaultEnvironment = defaultEnvironment
            self.instructions = instructions
            self.compaction = compaction
            self.experimental = experimental
        }
    }
}

extension OpenAI.AgentResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.AgentResource.ServiceTier {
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

extension OpenAI.AgentResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent
    }
}

extension OpenAI.AgentResource {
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
