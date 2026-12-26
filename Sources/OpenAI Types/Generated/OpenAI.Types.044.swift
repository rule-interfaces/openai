public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum CreateAutomationParams: Hashable, Sendable, JSON.Coded {
        indirect case createAutomationParamsPeriodic(OpenAI.CreateAutomationParamsPeriodic)
        indirect case createAutomationParamsOnce(OpenAI.CreateAutomationParamsOnce)
        case other(JSON)
    }
}

extension OpenAI.CreateAutomationParams {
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
