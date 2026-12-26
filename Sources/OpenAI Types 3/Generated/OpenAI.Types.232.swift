public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum AutomationCreatedByResource: Hashable, Sendable, JSON.Coded {
        indirect case automationCreatedByResourceDeveloper(OpenAI.AutomationCreatedByResourceDeveloper)
        indirect case automationCreatedByResourceAgent(OpenAI.AutomationCreatedByResourceAgent)
        case other(JSON)
    }
}

extension OpenAI.AutomationCreatedByResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("agent") { return .automationCreatedByResourceAgent(try OpenAI.AutomationCreatedByResourceAgent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("developer") { return .automationCreatedByResourceDeveloper(try OpenAI.AutomationCreatedByResourceDeveloper.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .automationCreatedByResourceDeveloper(let value): try OpenAI.AutomationCreatedByResourceDeveloper.coder.json(value)
                case .automationCreatedByResourceAgent(let value): try OpenAI.AutomationCreatedByResourceAgent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
