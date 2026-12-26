public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMCPToolChoiceParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveMCPToolChoiceParam.TypeValue
        public var serverLabel: String
        public var name: String?

        public init(serverLabel: String, name: String? = nil) {
            self.serverLabel = serverLabel
            self.name = name
            self.type = .mcp
        }

        private init(type: OpenAI.LiveMCPToolChoiceParam.TypeValue, serverLabel: String, name: String?) {
            self.type = type
            self.serverLabel = serverLabel
            self.name = name
        }
    }
}

extension OpenAI.LiveMCPToolChoiceParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveMCPToolChoiceParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}
