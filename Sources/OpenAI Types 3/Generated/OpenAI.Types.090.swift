public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        indirect case betaDirectToolCallCallerParam(OpenAI.BetaDirectToolCallCallerParam)
        indirect case betaProgramToolCallCallerParam(OpenAI.BetaProgramToolCallCallerParam)
        case other(JSON)
    }
}

extension OpenAI.BetaToolCallCallerParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("program") { return .betaProgramToolCallCallerParam(try OpenAI.BetaProgramToolCallCallerParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("direct") { return .betaDirectToolCallCallerParam(try OpenAI.BetaDirectToolCallCallerParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaDirectToolCallCallerParam(let value): try OpenAI.BetaDirectToolCallCallerParam.coder.json(value)
                case .betaProgramToolCallCallerParam(let value): try OpenAI.BetaProgramToolCallCallerParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
