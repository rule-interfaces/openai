public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    public enum EnvironmentParam: Hashable, Sendable, JSON.Coded {
        indirect case environmentParamNone(OpenAI.EnvironmentParamNone)
        indirect case environmentParamOpenaiHosted(OpenAI.EnvironmentParamOpenaiHosted)
        indirect case environmentParamSelfHosted(OpenAI.EnvironmentParamSelfHosted)
        case other(JSON)
    }
}

extension OpenAI.EnvironmentParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("self_hosted") { return .environmentParamSelfHosted(try OpenAI.EnvironmentParamSelfHosted.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("none") { return .environmentParamNone(try OpenAI.EnvironmentParamNone.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openai_hosted") { return .environmentParamOpenaiHosted(try OpenAI.EnvironmentParamOpenaiHosted.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .environmentParamNone(let value): try OpenAI.EnvironmentParamNone.coder.json(value)
                case .environmentParamOpenaiHosted(let value): try OpenAI.EnvironmentParamOpenaiHosted.coder.json(value)
                case .environmentParamSelfHosted(let value): try OpenAI.EnvironmentParamSelfHosted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
