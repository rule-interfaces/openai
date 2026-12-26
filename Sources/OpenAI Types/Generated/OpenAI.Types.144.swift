public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI {
    public enum SessionMessageParam: Hashable, Sendable, JSON.Coded {
        indirect case sessionMessageParamUser(OpenAI.SessionMessageParamUser)
        indirect case sessionMessageParamDeveloper(OpenAI.SessionMessageParamDeveloper)
        indirect case sessionMessageParamAssistant(OpenAI.SessionMessageParamAssistant)
        case other(JSON)
    }
}

extension OpenAI.SessionMessageParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("user") && json["type"] == .string("message") {
                    return .sessionMessageParamUser(try OpenAI.SessionMessageParamUser.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("developer") && json["type"] == .string("message") {
                    return .sessionMessageParamDeveloper(try OpenAI.SessionMessageParamDeveloper.coder.parse(json: json))
                }
                if json.isObject && json["role"] == .string("assistant") && json["type"] == .string("message") {
                    return .sessionMessageParamAssistant(try OpenAI.SessionMessageParamAssistant.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sessionMessageParamUser(let value): try OpenAI.SessionMessageParamUser.coder.json(value)
                case .sessionMessageParamDeveloper(let value): try OpenAI.SessionMessageParamDeveloper.coder.json(value)
                case .sessionMessageParamAssistant(let value): try OpenAI.SessionMessageParamAssistant.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
