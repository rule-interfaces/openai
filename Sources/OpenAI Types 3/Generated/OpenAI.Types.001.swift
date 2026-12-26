public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaConversationParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case betaConversationParam2(OpenAI.BetaConversationParam2)
        case other(JSON)
    }
}

extension OpenAI.BetaConversationParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["id"]) { return .betaConversationParam2(try OpenAI.BetaConversationParam2.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .betaConversationParam2(let value): try OpenAI.BetaConversationParam2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
