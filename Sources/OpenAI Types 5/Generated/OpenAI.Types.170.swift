public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    public enum AutomationEnvironmentResource: Hashable, Sendable, JSON.Coded {
        indirect case automationEnvironmentResourceNone(OpenAI.AutomationEnvironmentResourceNone)
        indirect case automationEnvironmentResourceOpenaiHosted(OpenAI.AutomationEnvironmentResourceOpenaiHosted)
        indirect case automationEnvironmentResourceSelfHosted(OpenAI.AutomationEnvironmentResourceSelfHosted)
        case other(JSON)
    }
}

extension OpenAI.AutomationEnvironmentResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("self_hosted") {
                    return .automationEnvironmentResourceSelfHosted(try OpenAI.AutomationEnvironmentResourceSelfHosted.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("none") { return .automationEnvironmentResourceNone(try OpenAI.AutomationEnvironmentResourceNone.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openai_hosted") {
                    return .automationEnvironmentResourceOpenaiHosted(try OpenAI.AutomationEnvironmentResourceOpenaiHosted.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .automationEnvironmentResourceNone(let value): try OpenAI.AutomationEnvironmentResourceNone.coder.json(value)
                case .automationEnvironmentResourceOpenaiHosted(let value): try OpenAI.AutomationEnvironmentResourceOpenaiHosted.coder.json(value)
                case .automationEnvironmentResourceSelfHosted(let value): try OpenAI.AutomationEnvironmentResourceSelfHosted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
