public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum EnvironmentResource: Hashable, Sendable, JSON.Coded {
        indirect case environmentResourceNone(OpenAI.EnvironmentResourceNone)
        indirect case environmentResourceOpenaiHosted(OpenAI.EnvironmentResourceOpenaiHosted)
        indirect case environmentResourceSelfHosted(OpenAI.EnvironmentResourceSelfHosted)
        case other(JSON)
    }
}

extension OpenAI.EnvironmentResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("openai_hosted") { return .environmentResourceOpenaiHosted(try OpenAI.EnvironmentResourceOpenaiHosted.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("self_hosted") { return .environmentResourceSelfHosted(try OpenAI.EnvironmentResourceSelfHosted.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("none") { return .environmentResourceNone(try OpenAI.EnvironmentResourceNone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .environmentResourceNone(let value): try OpenAI.EnvironmentResourceNone.coder.json(value)
                case .environmentResourceOpenaiHosted(let value): try OpenAI.EnvironmentResourceOpenaiHosted.coder.json(value)
                case .environmentResourceSelfHosted(let value): try OpenAI.EnvironmentResourceSelfHosted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
