public import JSON
public import JSON_Macros

extension OpenAI {
    public enum ConfigurationToolRef: Hashable, Sendable, JSON.Coded {
        indirect case functionToolRefParam(OpenAI.FunctionToolRefParam)
        indirect case customToolRefParam(OpenAI.CustomToolRefParam)
        indirect case namespaceToolRefParam(OpenAI.NamespaceToolRefParam)
        indirect case mcpToolRefParam(OpenAI.McpToolRefParam)
        indirect case hostedToolRefParam(OpenAI.HostedToolRefParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .functionToolRefParam(try OpenAI.FunctionToolRefParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .customToolRefParam(try OpenAI.CustomToolRefParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("namespace") { return .namespaceToolRefParam(try OpenAI.NamespaceToolRefParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp") { return .mcpToolRefParam(try OpenAI.McpToolRefParam.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["type"]) { return .hostedToolRefParam(try OpenAI.HostedToolRefParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .functionToolRefParam(let value): try OpenAI.FunctionToolRefParam.coder.json(value)
                    case .customToolRefParam(let value): try OpenAI.CustomToolRefParam.coder.json(value)
                    case .namespaceToolRefParam(let value): try OpenAI.NamespaceToolRefParam.coder.json(value)
                    case .mcpToolRefParam(let value): try OpenAI.McpToolRefParam.coder.json(value)
                    case .hostedToolRefParam(let value): try OpenAI.HostedToolRefParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvalItemContentOutputText: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}
