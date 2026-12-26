public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    public enum CreateSessionItemParam: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.SessionMessageParam)
        indirect case sessionFunctionParamFunctionCall(OpenAI.SessionFunctionParamFunctionCall)
        indirect case sessionFunctionParamFunctionCallOutput(OpenAI.SessionFunctionParamFunctionCallOutput)
        case other(JSON)
    }
}

extension OpenAI.CreateSessionItemParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function_call") { return .sessionFunctionParamFunctionCall(try OpenAI.SessionFunctionParamFunctionCall.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function_call_output") {
                    return .sessionFunctionParamFunctionCallOutput(try OpenAI.SessionFunctionParamFunctionCallOutput.coder.parse(json: json))
                }
                if true { return .any(try OpenAI.SessionMessageParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAI.SessionMessageParam.coder.json(value)
                case .sessionFunctionParamFunctionCall(let value): try OpenAI.SessionFunctionParamFunctionCall.coder.json(value)
                case .sessionFunctionParamFunctionCallOutput(let value): try OpenAI.SessionFunctionParamFunctionCallOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
