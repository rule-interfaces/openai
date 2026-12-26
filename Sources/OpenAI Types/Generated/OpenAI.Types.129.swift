public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAdditionalTools: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaAdditionalTools.TypeValue
        public var id: String
        public var role: OpenAI.BetaAdditionalTools.Role
        public var tools: [OpenAI.BetaReplayTool]
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, role: OpenAI.BetaAdditionalTools.Role, tools: [OpenAI.BetaReplayTool], agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.role = role
            self.tools = tools
            self.agent = agent
            self.type = .additionalTools
        }

        private init(type: OpenAI.BetaAdditionalTools.TypeValue, id: String, role: OpenAI.BetaAdditionalTools.Role, tools: [OpenAI.BetaReplayTool], agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.role = role
            self.tools = tools
            self.agent = agent
        }
    }
}

extension OpenAI.BetaAdditionalTools.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaAdditionalTools.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            case "critic": .critic
            case "discriminator": .discriminator
            case "developer": .developer
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .critic: "critic"
        case .discriminator: "discriminator"
        case .developer: "developer"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaAdditionalTools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case additionalTools = "additional_tools"
    }
}

extension OpenAI.BetaAdditionalTools {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case user
        case assistant
        case system
        case critic
        case discriminator
        case developer
        case tool
        case other(String)
    }
}
