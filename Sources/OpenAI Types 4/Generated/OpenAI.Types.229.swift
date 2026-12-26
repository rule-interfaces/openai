public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchOutputNamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolSearchOutputNamespaceToolParam.TypeValue
        public var name: String
        public var description: String
        public var tools: [OpenAI.BetaToolSearchOutputNamespaceToolParam.Tools]

        public init(name: String, description: String, tools: [OpenAI.BetaToolSearchOutputNamespaceToolParam.Tools]) {
            self.name = name
            self.description = description
            self.tools = tools
            self.type = .namespace
        }

        private init(type: OpenAI.BetaToolSearchOutputNamespaceToolParam.TypeValue, name: String, description: String, tools: [OpenAI.BetaToolSearchOutputNamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension OpenAI.BetaToolSearchOutputNamespaceToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolSearchOutputNamespaceToolParam.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .betaToolSearchOutputFunctionToolParam(try OpenAI.BetaToolSearchOutputFunctionToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .betaCustomToolParam(try OpenAI.BetaCustomToolParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaToolSearchOutputFunctionToolParam(let value): try OpenAI.BetaToolSearchOutputFunctionToolParam.coder.json(value)
                case .betaCustomToolParam(let value): try OpenAI.BetaCustomToolParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaToolSearchOutputNamespaceToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}

extension OpenAI.BetaToolSearchOutputNamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case betaToolSearchOutputFunctionToolParam(OpenAI.BetaToolSearchOutputFunctionToolParam)
        indirect case betaCustomToolParam(OpenAI.BetaCustomToolParam)
        case other(JSON)
    }
}
