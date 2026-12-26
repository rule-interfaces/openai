public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum AutomationTargetResource: Hashable, Sendable, JSON.Coded {
        indirect case automationTargetResourceNewSession(OpenAI.AutomationTargetResourceNewSession)
        indirect case automationTargetResourceExistingSession(OpenAI.AutomationTargetResourceExistingSession)
        case other(JSON)
    }
}

extension OpenAI.AutomationTargetResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("new_session") { return .automationTargetResourceNewSession(try OpenAI.AutomationTargetResourceNewSession.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("existing_session") {
                    return .automationTargetResourceExistingSession(try OpenAI.AutomationTargetResourceExistingSession.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .automationTargetResourceNewSession(let value): try OpenAI.AutomationTargetResourceNewSession.coder.json(value)
                case .automationTargetResourceExistingSession(let value): try OpenAI.AutomationTargetResourceExistingSession.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
