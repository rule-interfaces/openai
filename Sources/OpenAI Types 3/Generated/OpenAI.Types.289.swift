public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaFunctionShellCallOutputOutcomeParam: Hashable, Sendable, JSON.Coded {
        indirect case betaFunctionShellCallOutputTimeoutOutcomeParam(OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam)
        indirect case betaFunctionShellCallOutputExitOutcomeParam(OpenAI.BetaFunctionShellCallOutputExitOutcomeParam)
        case other(JSON)
    }
}

extension OpenAI.BetaFunctionShellCallOutputOutcomeParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("exit") {
                    return .betaFunctionShellCallOutputExitOutcomeParam(try OpenAI.BetaFunctionShellCallOutputExitOutcomeParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("timeout") {
                    return .betaFunctionShellCallOutputTimeoutOutcomeParam(try OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaFunctionShellCallOutputTimeoutOutcomeParam(let value): try OpenAI.BetaFunctionShellCallOutputTimeoutOutcomeParam.coder.json(value)
                case .betaFunctionShellCallOutputExitOutcomeParam(let value): try OpenAI.BetaFunctionShellCallOutputExitOutcomeParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
