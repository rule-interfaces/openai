public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaNamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaNamespaceToolParam.TypeValue
        public var name: String
        public var description: String
        public var tools: [OpenAI.BetaNamespaceToolParam.Tools]

        public init(name: String, description: String, tools: [OpenAI.BetaNamespaceToolParam.Tools]) {
            self.name = name
            self.description = description
            self.tools = tools
            self.type = .namespace
        }

        private init(type: OpenAI.BetaNamespaceToolParam.TypeValue, name: String, description: String, tools: [OpenAI.BetaNamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension OpenAI.BetaNamespaceToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaNamespaceToolParam.Tools {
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

extension OpenAI.BetaNamespaceToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}

extension OpenAI.BetaNamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case betaFunctionToolParam(OpenAI.BetaFunctionToolParam)
        indirect case betaCustomToolParam(OpenAI.BetaCustomToolParam)
        case other(JSON)
    }
}
