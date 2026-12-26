public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAdditionalToolsItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaAdditionalToolsItemParam.TypeValue
        public let role: OpenAI.BetaAdditionalToolsItemParam.Role
        public var tools: [OpenAI.BetaReplayTool]
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(tools: [OpenAI.BetaReplayTool], agent: OpenAI.BetaAgentTagParam? = nil, id: String? = nil) {
            self.tools = tools
            self.agent = agent
            self.id = id
            self.type = .additionalTools
            self.role = .developer
        }

        private init(
            type: OpenAI.BetaAdditionalToolsItemParam.TypeValue,
            role: OpenAI.BetaAdditionalToolsItemParam.Role,
            tools: [OpenAI.BetaReplayTool],
            agent: OpenAI.BetaAgentTagParam?,
            id: String?
        ) {
            self.type = type
            self.role = role
            self.tools = tools
            self.agent = agent
            self.id = id
        }
    }
}

extension OpenAI.BetaAdditionalToolsItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaAdditionalToolsItemParam.Role {
    public var description: String { rawValue }
}

extension OpenAI.BetaAdditionalToolsItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case additionalTools = "additional_tools"
    }
}

extension OpenAI.BetaAdditionalToolsItemParam {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}
