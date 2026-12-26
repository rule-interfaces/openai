public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum AgentEnvironmentResource: Hashable, Sendable, JSON.Coded {
        indirect case agentEnvironmentResourceNone(OpenAI.AgentEnvironmentResourceNone)
        indirect case agentEnvironmentResourceOpenaiHosted(OpenAI.AgentEnvironmentResourceOpenaiHosted)
        case other(JSON)
    }
}

extension OpenAI.AgentEnvironmentResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("openai_hosted") { return .agentEnvironmentResourceOpenaiHosted(try OpenAI.AgentEnvironmentResourceOpenaiHosted.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("none") { return .agentEnvironmentResourceNone(try OpenAI.AgentEnvironmentResourceNone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .agentEnvironmentResourceNone(let value): try OpenAI.AgentEnvironmentResourceNone.coder.json(value)
                case .agentEnvironmentResourceOpenaiHosted(let value): try OpenAI.AgentEnvironmentResourceOpenaiHosted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
