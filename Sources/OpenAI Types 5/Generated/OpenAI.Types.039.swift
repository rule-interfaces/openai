public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum AgentEnvironmentParam: Hashable, Sendable, JSON.Coded {
        indirect case agentEnvironmentParamNone(OpenAI.AgentEnvironmentParamNone)
        indirect case agentEnvironmentParamOpenaiHosted(OpenAI.AgentEnvironmentParamOpenaiHosted)
        case other(JSON)
    }
}

extension OpenAI.AgentEnvironmentParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("none") { return .agentEnvironmentParamNone(try OpenAI.AgentEnvironmentParamNone.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openai_hosted") { return .agentEnvironmentParamOpenaiHosted(try OpenAI.AgentEnvironmentParamOpenaiHosted.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .agentEnvironmentParamNone(let value): try OpenAI.AgentEnvironmentParamNone.coder.json(value)
                case .agentEnvironmentParamOpenaiHosted(let value): try OpenAI.AgentEnvironmentParamOpenaiHosted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
