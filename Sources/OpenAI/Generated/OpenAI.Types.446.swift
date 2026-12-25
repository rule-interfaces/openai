public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationInvocationSourceResourceAutomation: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var automation: OpenAI.AutomationResource

        public init(type: String, automation: OpenAI.AutomationResource) {
            self.type = type
            self.automation = automation
        }
    }
}

extension OpenAI {
    public enum AutomationTargetResource: Hashable, Sendable, JSON.Coded {
        indirect case automationTargetResourceNewSession(OpenAI.AutomationTargetResourceNewSession)
        indirect case automationTargetResourceExistingSession(OpenAI.AutomationTargetResourceExistingSession)
        case other(JSON)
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
}

extension OpenAI {
    public enum AutomationCreatedByResource: Hashable, Sendable, JSON.Coded {
        indirect case automationCreatedByResourceDeveloper(OpenAI.AutomationCreatedByResourceDeveloper)
        indirect case automationCreatedByResourceAgent(OpenAI.AutomationCreatedByResourceAgent)
        case other(JSON)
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
}
