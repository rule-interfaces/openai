public import JSON

extension OpenAI {
    public enum BetaConfigurationToolRef: Hashable, Sendable, JSON.Coded {
        indirect case betaFunctionToolRefParam(OpenAI.BetaFunctionToolRefParam)
        indirect case betaCustomToolRefParam(OpenAI.BetaCustomToolRefParam)
        indirect case betaNamespaceToolRefParam(OpenAI.BetaNamespaceToolRefParam)
        indirect case betaMcpToolRefParam(OpenAI.BetaMcpToolRefParam)
        indirect case betaHostedToolRefParam(OpenAI.BetaHostedToolRefParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .betaFunctionToolRefParam(try OpenAI.BetaFunctionToolRefParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom") { return .betaCustomToolRefParam(try OpenAI.BetaCustomToolRefParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("namespace") { return .betaNamespaceToolRefParam(try OpenAI.BetaNamespaceToolRefParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp") { return .betaMcpToolRefParam(try OpenAI.BetaMcpToolRefParam.coder.parse(json: json)) }
                    if json.isObject && OpenAI.has(json, ["type"]) { return .betaHostedToolRefParam(try OpenAI.BetaHostedToolRefParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaFunctionToolRefParam(let value): try OpenAI.BetaFunctionToolRefParam.coder.json(value)
                    case .betaCustomToolRefParam(let value): try OpenAI.BetaCustomToolRefParam.coder.json(value)
                    case .betaNamespaceToolRefParam(let value): try OpenAI.BetaNamespaceToolRefParam.coder.json(value)
                    case .betaMcpToolRefParam(let value): try OpenAI.BetaMcpToolRefParam.coder.json(value)
                    case .betaHostedToolRefParam(let value): try OpenAI.BetaHostedToolRefParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
