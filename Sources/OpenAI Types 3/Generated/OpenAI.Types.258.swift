public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum FunctionShellCallOutputOutcomeParam: Hashable, Sendable, JSON.Coded {
        indirect case functionShellCallOutputTimeoutOutcomeParam(OpenAI.FunctionShellCallOutputTimeoutOutcomeParam)
        indirect case functionShellCallOutputExitOutcomeParam(OpenAI.FunctionShellCallOutputExitOutcomeParam)
        case other(JSON)
    }
}

extension OpenAI.FunctionShellCallOutputOutcomeParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("exit") { return .functionShellCallOutputExitOutcomeParam(try OpenAI.FunctionShellCallOutputExitOutcomeParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("timeout") {
                    return .functionShellCallOutputTimeoutOutcomeParam(try OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .functionShellCallOutputTimeoutOutcomeParam(let value): try OpenAI.FunctionShellCallOutputTimeoutOutcomeParam.coder.json(value)
                case .functionShellCallOutputExitOutcomeParam(let value): try OpenAI.FunctionShellCallOutputExitOutcomeParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
