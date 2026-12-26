public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ToolSearchToolParam.TypeValue
        public var execution: OpenAI.ToolSearchToolParam.Execution?
        public var description: String?
        public var parameters: JSON?

        public init(execution: OpenAI.ToolSearchToolParam.Execution? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.execution = execution
            self.description = description
            self.parameters = parameters
            self.type = .toolSearch
        }

        private init(type: OpenAI.ToolSearchToolParam.TypeValue, execution: OpenAI.ToolSearchToolParam.Execution?, description: String?, parameters: JSON?) {
            self.type = type
            self.execution = execution
            self.description = description
            self.parameters = parameters
        }
    }
}

extension OpenAI.ToolSearchToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolSearchToolParam.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server": .server
            case "client": .client
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .server: "server"
        case .client: "client"
        case .other(let value): value
        }
    }
}

extension OpenAI.ToolSearchToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearch = "tool_search"
    }
}

extension OpenAI.ToolSearchToolParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}
