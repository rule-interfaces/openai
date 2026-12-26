public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum LiveInitialItem: Hashable, Sendable, JSON.Coded {
        indirect case liveInitialDeveloperMessageItemParam(OpenAI.LiveInitialDeveloperMessageItemParam)
        indirect case liveInitialUserMessageItemParam(OpenAI.LiveInitialUserMessageItemParam)
        indirect case liveInitialAssistantMessageItemParam(OpenAI.LiveInitialAssistantMessageItemParam)
        case other(JSON)
    }
}

extension OpenAI.LiveInitialItem {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message") && json["role"] == .string("developer") {
                    return .liveInitialDeveloperMessageItemParam(try OpenAI.LiveInitialDeveloperMessageItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("message") && json["role"] == .string("user") {
                    return .liveInitialUserMessageItemParam(try OpenAI.LiveInitialUserMessageItemParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("message") && json["role"] == .string("assistant") {
                    return .liveInitialAssistantMessageItemParam(try OpenAI.LiveInitialAssistantMessageItemParam.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveInitialDeveloperMessageItemParam(let value): try OpenAI.LiveInitialDeveloperMessageItemParam.coder.json(value)
                case .liveInitialUserMessageItemParam(let value): try OpenAI.LiveInitialUserMessageItemParam.coder.json(value)
                case .liveInitialAssistantMessageItemParam(let value): try OpenAI.LiveInitialAssistantMessageItemParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
