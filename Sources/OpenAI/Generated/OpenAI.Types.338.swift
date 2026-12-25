public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAdditionalTools: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var role: OpenAI.BetaAdditionalTools.Role
        public var tools: [OpenAI.BetaReplayTool]
        public var agent: OpenAI.BetaAgentTag?

        public init(type: String, id: String, role: OpenAI.BetaAdditionalTools.Role, tools: [OpenAI.BetaReplayTool], agent: OpenAI.BetaAgentTag? = nil) {
            self.type = type
            self.id = id
            self.role = role
            self.tools = tools
            self.agent = agent
        }
    }
}

extension OpenAI.BetaAdditionalTools {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case unknown
        case user
        case assistant
        case system
        case critic
        case discriminator
        case developer
        case tool
        case other(String)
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
        public var rawValue: String {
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
}
