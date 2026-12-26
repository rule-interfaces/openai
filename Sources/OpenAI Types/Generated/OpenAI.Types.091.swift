public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalToolsItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AdditionalToolsItemParam.TypeValue
        public let role: OpenAI.AdditionalToolsItemParam.Role
        public var tools: [OpenAI.ReplayTool]
        public var id: String?

        public init(tools: [OpenAI.ReplayTool], id: String? = nil) {
            self.tools = tools
            self.id = id
            self.type = .additionalTools
            self.role = .developer
        }

        private init(type: OpenAI.AdditionalToolsItemParam.TypeValue, role: OpenAI.AdditionalToolsItemParam.Role, tools: [OpenAI.ReplayTool], id: String?) {
            self.type = type
            self.role = role
            self.tools = tools
            self.id = id
        }
    }
}

extension OpenAI.AdditionalToolsItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AdditionalToolsItemParam.Role {
    public var description: String { rawValue }
}

extension OpenAI.AdditionalToolsItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case additionalTools = "additional_tools"
    }
}

extension OpenAI.AdditionalToolsItemParam {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}
