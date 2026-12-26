public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum AutomationInvocationSourceResource: Hashable, Sendable, JSON.Coded {
        indirect case automationInvocationSourceResourceManual(OpenAI.AutomationInvocationSourceResourceManual)
        indirect case automationInvocationSourceResourceAutomation(OpenAI.AutomationInvocationSourceResourceAutomation)
        case other(JSON)
    }
}

extension OpenAI.AutomationInvocationSourceResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("automation") {
                    return .automationInvocationSourceResourceAutomation(try OpenAI.AutomationInvocationSourceResourceAutomation.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("manual") { return .automationInvocationSourceResourceManual(try OpenAI.AutomationInvocationSourceResourceManual.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .automationInvocationSourceResourceManual(let value): try OpenAI.AutomationInvocationSourceResourceManual.coder.json(value)
                case .automationInvocationSourceResourceAutomation(let value): try OpenAI.AutomationInvocationSourceResourceAutomation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
