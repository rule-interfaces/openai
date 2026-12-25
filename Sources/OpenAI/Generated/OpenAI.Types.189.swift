public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var tools: [OpenAI.NamespaceToolParam.Tools]

        public init(type: String, name: String, description: String, tools: [OpenAI.NamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension OpenAI.NamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case functionToolParam(OpenAI.FunctionToolParam)
        indirect case customToolParam(OpenAI.CustomToolParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .functionToolParam(try OpenAI.FunctionToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .customToolParam(try OpenAI.CustomToolParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .functionToolParam(let value): try OpenAI.FunctionToolParam.coder.json(value)
                    case .customToolParam(let value): try OpenAI.CustomToolParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: OpenAI.ToolSearchToolParam.Execution?
        public var description: String?
        public var parameters: JSON?

        public init(type: String, execution: OpenAI.ToolSearchToolParam.Execution? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.type = type
            self.execution = execution
            self.description = description
            self.parameters = parameters
        }
    }
}

extension OpenAI.ToolSearchToolParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case server
        case client
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "server": .server
                case "client": .client
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .server: "server"
            case .client: "client"
            case .other(let value): value
            }
        }
    }
}
