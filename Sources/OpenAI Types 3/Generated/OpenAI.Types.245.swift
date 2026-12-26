public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum BetaToolCallCaller: Hashable, Sendable, JSON.Coded {
        indirect case betaDirectToolCallCaller(OpenAI.BetaDirectToolCallCaller)
        indirect case betaProgramToolCallCaller(OpenAI.BetaProgramToolCallCaller)
        case other(JSON)
    }
}

extension OpenAI.BetaToolCallCaller {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("program") { return .betaProgramToolCallCaller(try OpenAI.BetaProgramToolCallCaller.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("direct") { return .betaDirectToolCallCaller(try OpenAI.BetaDirectToolCallCaller.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaDirectToolCallCaller(let value): try OpenAI.BetaDirectToolCallCaller.coder.json(value)
                case .betaProgramToolCallCaller(let value): try OpenAI.BetaProgramToolCallCaller.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
