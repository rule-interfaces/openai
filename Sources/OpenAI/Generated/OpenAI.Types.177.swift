public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaNamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var tools: [OpenAI.BetaNamespaceToolParam.Tools]

        public init(type: String, name: String, description: String, tools: [OpenAI.BetaNamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension OpenAI.BetaNamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case betaFunctionToolParam(OpenAI.BetaFunctionToolParam)
        indirect case betaCustomToolParam(OpenAI.BetaCustomToolParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .betaFunctionToolParam(try OpenAI.BetaFunctionToolParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .betaCustomToolParam(try OpenAI.BetaCustomToolParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaFunctionToolParam(let value): try OpenAI.BetaFunctionToolParam.coder.json(value)
                    case .betaCustomToolParam(let value): try OpenAI.BetaCustomToolParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var execution: OpenAI.BetaToolSearchToolParam.Execution?
        public var description: String?
        public var parameters: JSON?

        public init(type: String, execution: OpenAI.BetaToolSearchToolParam.Execution? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.type = type
            self.execution = execution
            self.description = description
            self.parameters = parameters
        }
    }
}

extension OpenAI.BetaToolSearchToolParam {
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
