public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum AutomationTargetParam: Hashable, Sendable, JSON.Coded {
        indirect case automationTargetParamNewSession(OpenAI.AutomationTargetParamNewSession)
        indirect case automationTargetParamExistingSession(OpenAI.AutomationTargetParamExistingSession)
        case other(JSON)
    }
}

extension OpenAI.AutomationTargetParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("new_session") { return .automationTargetParamNewSession(try OpenAI.AutomationTargetParamNewSession.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("existing_session") {
                    return .automationTargetParamExistingSession(try OpenAI.AutomationTargetParamExistingSession.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .automationTargetParamNewSession(let value): try OpenAI.AutomationTargetParamNewSession.coder.json(value)
                case .automationTargetParamExistingSession(let value): try OpenAI.AutomationTargetParamExistingSession.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
