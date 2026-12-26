public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum AutomationResource: Hashable, Sendable, JSON.Coded {
        indirect case agentAutomation(OpenAI.AutomationResourcePeriodic)
        indirect case agentAutomationValue(OpenAI.AutomationResourceOnce)
        case other(JSON)
    }
}

extension OpenAI.AutomationResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("periodic") && json["object"] == .string("agent.automation") {
                    return .agentAutomation(try OpenAI.AutomationResourcePeriodic.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("once") && json["object"] == .string("agent.automation") {
                    return .agentAutomationValue(try OpenAI.AutomationResourceOnce.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .agentAutomation(let value): try OpenAI.AutomationResourcePeriodic.coder.json(value)
                case .agentAutomationValue(let value): try OpenAI.AutomationResourceOnce.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
