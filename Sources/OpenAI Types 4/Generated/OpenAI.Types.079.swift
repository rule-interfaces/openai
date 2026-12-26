public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.NamespaceToolParam.TypeValue
        public var name: String
        public var description: String
        public var tools: [OpenAI.NamespaceToolParam.Tools]

        public init(name: String, description: String, tools: [OpenAI.NamespaceToolParam.Tools]) {
            self.name = name
            self.description = description
            self.tools = tools
            self.type = .namespace
        }

        private init(type: OpenAI.NamespaceToolParam.TypeValue, name: String, description: String, tools: [OpenAI.NamespaceToolParam.Tools]) {
            self.type = type
            self.name = name
            self.description = description
            self.tools = tools
        }
    }
}

extension OpenAI.NamespaceToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.NamespaceToolParam.Tools {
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

extension OpenAI.NamespaceToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespace
    }
}

extension OpenAI.NamespaceToolParam {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case functionToolParam(OpenAI.FunctionToolParam)
        indirect case customToolParam(OpenAI.CustomToolParam)
        case other(JSON)
    }
}
