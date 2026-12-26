public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchOutputNamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ToolSearchOutputNamespaceToolParam.TypeValue
        public var name: String
        public var description: String
        public var tools: [OpenAI.ToolSearchOutputNamespaceToolParam.Tools]

        public init(name: String, description: String, tools: [OpenAI.ToolSearchOutputNamespaceToolParam.Tools]) {
            self.name = name
            self.description = description
            self.tools = tools
            self.type = .namespace
        }

        private init(type: OpenAI.ToolSearchOutputNamespaceToolParam.TypeValue, name: String, description: String, tools: [OpenAI.ToolSearchOutputNamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension OpenAI.ToolSearchOutputNamespaceToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ToolSearchOutputNamespaceToolParam.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .toolSearchOutputFunctionToolParam(try OpenAI.ToolSearchOutputFunctionToolParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customToolParam(try OpenAI.CustomToolParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolSearchOutputFunctionToolParam(let value): try OpenAI.ToolSearchOutputFunctionToolParam.coder.json(value)
                case .customToolParam(let value): try OpenAI.CustomToolParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ToolSearchOutputNamespaceToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}

extension OpenAI.ToolSearchOutputNamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case toolSearchOutputFunctionToolParam(OpenAI.ToolSearchOutputFunctionToolParam)
        indirect case customToolParam(OpenAI.CustomToolParam)
        case other(JSON)
    }
}
