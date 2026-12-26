public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaSessionAgentParam: Hashable, Sendable, JSON.Coded {
        public var experimental: OpenAI.ExperimentalConfigOverridesParam?
        public var model: String?
        public var reasoning: OpenAI.ReasoningParam?
        public var text: OpenAI.TextParam?
        public var serviceTier: OpenAI.BetaSessionAgentParam.ServiceTier?
        public var instructions: String?
        public var multiAgent: OpenAI.BetaSessionAgentParam.MultiAgent?
        public var compaction: OpenAI.CompactionParam?
        public var tools: [OpenAI.AgentToolConfigParam]?
        public var defaultEnvironment: OpenAI.AgentEnvironmentParam?
        public var id: String?
        public var object: String?
        public var name: String?
        public var metadata: [String: String]?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            experimental: OpenAI.ExperimentalConfigOverridesParam? = nil,
            model: String? = nil,
            reasoning: OpenAI.ReasoningParam? = nil,
            text: OpenAI.TextParam? = nil,
            serviceTier: OpenAI.BetaSessionAgentParam.ServiceTier? = nil,
            instructions: String? = nil,
            multiAgent: OpenAI.BetaSessionAgentParam.MultiAgent? = nil,
            compaction: OpenAI.CompactionParam? = nil,
            tools: [OpenAI.AgentToolConfigParam]? = nil,
            defaultEnvironment: OpenAI.AgentEnvironmentParam? = nil,
            id: String? = nil,
            object: String? = nil,
            name: String? = nil,
            metadata: [String: String]? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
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
            self.defaultEnvironment = defaultEnvironment
            self.id = id
            self.object = object
            self.name = name
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension OpenAI.BetaSessionAgentParam.ServiceTier {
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

extension OpenAI.BetaSessionAgentParam.MultiAgent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["enabled"]) {
                    do throws(JSON.Error) {
                        return .multiAgentConfigCurrentParam(try OpenAI.MultiAgentConfigCurrentParam.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && OpenAI.has(json, ["enabled"]) { return .multiAgentConfigResource(try OpenAI.MultiAgentConfigResource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .multiAgentConfigCurrentParam(let value): try OpenAI.MultiAgentConfigCurrentParam.coder.json(value)
                case .multiAgentConfigResource(let value): try OpenAI.MultiAgentConfigResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaSessionAgentParam {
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

extension OpenAI.BetaSessionAgentParam {
    public enum MultiAgent: Hashable, Sendable, JSON.Coded {
        indirect case multiAgentConfigCurrentParam(OpenAI.MultiAgentConfigCurrentParam)
        indirect case multiAgentConfigResource(OpenAI.MultiAgentConfigResource)
        case other(JSON)
    }
}
