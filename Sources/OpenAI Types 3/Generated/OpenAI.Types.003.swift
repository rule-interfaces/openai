public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum ConversationParam: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case conversationParam2(OpenAI.ConversationParam2)
        case other(JSON)
    }
}

extension OpenAI.ConversationParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["id"]) { return .conversationParam2(try OpenAI.ConversationParam2.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .conversationParam2(let value): try OpenAI.ConversationParam2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
