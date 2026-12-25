public import JSON

extension OpenAI {
    public enum AutomationResource: Hashable, Sendable, JSON.Coded {
        indirect case agentAutomation(OpenAI.AutomationResourcePeriodic)
        indirect case agentAutomationValue(OpenAI.AutomationResourceOnce)
        case other(JSON)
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
}

extension OpenAI {
    public enum CreateAutomationParams: Hashable, Sendable, JSON.Coded {
        indirect case createAutomationParamsPeriodic(OpenAI.CreateAutomationParamsPeriodic)
        indirect case createAutomationParamsOnce(OpenAI.CreateAutomationParamsOnce)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("periodic") { return .createAutomationParamsPeriodic(try OpenAI.CreateAutomationParamsPeriodic.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("once") { return .createAutomationParamsOnce(try OpenAI.CreateAutomationParamsOnce.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createAutomationParamsPeriodic(let value): try OpenAI.CreateAutomationParamsPeriodic.coder.json(value)
                    case .createAutomationParamsOnce(let value): try OpenAI.CreateAutomationParamsOnce.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    public enum AutomationTargetParam: Hashable, Sendable, JSON.Coded {
        indirect case automationTargetParamNewSession(OpenAI.AutomationTargetParamNewSession)
        indirect case automationTargetParamExistingSession(OpenAI.AutomationTargetParamExistingSession)
        case other(JSON)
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
}
