public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPListTools: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.MCPListTools.TypeValue
        public var id: String
        public var serverLabel: String
        public var tools: [OpenAI.MCPListToolsTool]
        public var error: String?

        public init(id: String, serverLabel: String, tools: [OpenAI.MCPListToolsTool], error: String? = nil) {
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.error = error
            self.type = .mcpListTools
        }

        private init(type: OpenAI.MCPListTools.TypeValue, id: String, serverLabel: String, tools: [OpenAI.MCPListToolsTool], error: String?) {
            self.type = type
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.error = error
        }
    }
}

extension OpenAI.MCPListTools.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.MCPListTools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpListTools = "mcp_list_tools"
    }
}
