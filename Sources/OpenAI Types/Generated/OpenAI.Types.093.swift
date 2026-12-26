public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalTools: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AdditionalTools.TypeValue
        public var id: String
        public var role: OpenAI.AdditionalTools.Role
        public var tools: [OpenAI.ReplayTool]

        public init(id: String, role: OpenAI.AdditionalTools.Role, tools: [OpenAI.ReplayTool]) {
            self.id = id
            self.role = role
            self.tools = tools
            self.type = .additionalTools
        }

        private init(type: OpenAI.AdditionalTools.TypeValue, id: String, role: OpenAI.AdditionalTools.Role, tools: [OpenAI.ReplayTool]) {
            self.type = type
            self.id = id
            self.role = role
            self.tools = tools
        }
    }
}

extension OpenAI.AdditionalTools.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AdditionalTools.Role {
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

extension OpenAI.AdditionalTools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case additionalTools = "additional_tools"
    }
}

extension OpenAI.AdditionalTools {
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
