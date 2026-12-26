public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaMCPListTools: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaMCPListTools.TypeValue
        public var id: String
        public var serverLabel: String
        public var tools: [OpenAI.BetaMCPListToolsTool]
        public var agent: OpenAI.BetaAgentTag?
        public var error: String?

        public init(id: String, serverLabel: String, tools: [OpenAI.BetaMCPListToolsTool], agent: OpenAI.BetaAgentTag? = nil, error: String? = nil) {
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.agent = agent
            self.error = error
            self.type = .mcpListTools
        }

        private init(type: OpenAI.BetaMCPListTools.TypeValue, id: String, serverLabel: String, tools: [OpenAI.BetaMCPListToolsTool], agent: OpenAI.BetaAgentTag?, error: String?) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.agent = agent
            self.error = error
        }
    }
}

extension OpenAI.BetaMCPListTools.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaMCPListTools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpListTools = "mcp_list_tools"
    }
}
